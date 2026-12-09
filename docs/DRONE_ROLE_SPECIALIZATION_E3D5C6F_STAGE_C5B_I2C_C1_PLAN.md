# I2C-C1 — Normal gameplay entry activation and verification proposal

Date: 2026-12-09. **PROPOSED ONLY — implementation, F5 cutover, and verification execution not authorized by C0 closeout.**

## Current status — I2C-C1 fixture parser correction; full isolated F6 rerun required (2026-12-09)

Developer reported Godot parser error at new C1 fixture line 359: cannot pass Vector3 as Transform3D, at candidate `9dcc50e580137419ff3a3d3ce21c757240dc86e4` (documentation descendant fce3585d5ba723649b1e920322be3ca0261359fb). Source confirms adapter _direct_build_site_at takes Transform3D. Corrected only the new, unaccepted fixture call to _direct_build_site_at(PRESS, Transform3D(Basis.IDENTITY, PLACE)) at candidate `b68edcec82e09e1925261134d25fe7036d9a2b75`. Same alternate-route denial assertion, no weakened checks, no gameplay/configuration edits. Other related placement calls reviewed for this argument mismatch; no independent parser or engine execution. Screenshot shows additional error count, individual messages not provided; do not infer all errors resolved. Rerun entire 12-section A–L F6 res://tests/main_ordinary_construction_main_integration_c5b_i2c_c1_test.tscn; report first remaining error if any. No isolated acceptance; distinct inventory remains 114/1517. C0 accepted gameplay runtime, original Main, protected Main, all existing accepted tests and manifests unchanged; authorized production project entry remains configured. F5 manual gate pending isolated acceptance. Approved final matrix production 111/1468 + legacy-entry 4/61 unchanged, final manifest approval pending. No PR/merge, I3/I4 or expansion.

## Previous status — I2C-C1 implemented; isolated F6 verification open (2026-12-09)

Developer explicitly approved revised two-configuration matrix at `e8d190141585cf35d18ae73c21a14f7ee1412f04`, accepted prior project-entry consumer sweep and authorized actual C1 implementation under existing narrow scope. Implementation candidate `9dcc50e580137419ff3a3d3ce21c757240dc86e4`: only project.godot run/main_scene changed from legacy UID to res://scenes/core/main_gameplay_c5b_i2c_c.tscn; new tests/main_ordinary_construction_main_integration_c5b_i2c_c1_test.gd and .tscn added. No existing runtime script, authored scene, original Main, accepted test, historical manifest or other project setting changed. Protected Main remains 7763828e076ec2663fa614fc7d927eff567723d3. F5 production entry configured on feature branch only; no actual F5 execution/acceptance. No hand-generated UID; Godot may create new script companion locally.

New 12-section A–L fixture reads real ProjectSettings entry, requires exact production path, loads configured PackedScene as direct current scene with F6 runner as sibling; exercises live startup, legacy/hosted/late opt-in/duplicate-driver rejection, real finite services, placement and E/Ctrl+E authorization, physical custody, 7-unit/18s work and real Press operation, cancellation including paused return, generator pause/resume, actual combat and demolition salvage, legacy Storage/belt and actual production transport, camera/selection/HUD, repeated jobs/exhaustion and stale/foreign/fault rejection. Positive automated trials isolate unrelated enemy attacks only after live startup proof; genuine combat restores actual inherited enemy with documented test-only starting position and damage. Belt compatibility subtrial uses real placement and connection API with test-only alignment; manufacturing uses actual inventory input API. No synthetic time, grants, construction ledger or parallel driver. F5 manual must retain normal enemies and no test-only intervention. Static verification: exactly three-file implementation diff (one setting line + two new files), 12 labels in order, 30 unique function names, literal resource paths found in pinned tree, readback confirmed. No independent Godot import/parser/engine execution or inspection of developer local checkout/logs; candidate not accepted.

Next: clean local verification tree, pull feature branch, F6 res://tests/main_ordinary_construction_main_integration_c5b_i2c_c1_test.tscn; expected footer I2C-C1 MAIN INTEGRATION: 12/12 sections passed. Stop/report first parser, runtime or assertion error and unexpected warning/behavior; no acceptance inferred. Distinct accepted inventory remains **114 suites /1517 sections** until full isolated acceptance; then 115/1529. Genuine F5 12 manual scenarios separately gated after isolated verification. Approved final strategy production 111/1468 + legacy-entry 4/61 at identical C1 source checkpoint with only original project.godot restored in disposable worktree; combined 115/1529, separate final manifests subject to approval. Four unchanged legacy suites I2B1-A 16, I1 14, I2A 15, C0 16. C0 fresh 37/533 at `995bdcaf4116bee654819d50f691da6075de4289` remains historical acceptance, not C1 regression. No PR/merge, I3/I4 or non-Press construction expansion.

## Previous status — scope approved; pre-edit matrix amendment awaiting approval (2026-12-09)

The developer approved the original C1 implementation and entry cutover at `df0b2d2866ecf4740ddada43c202f5c47a7a1d96`, subject to the narrow pre-edit sweep. This amendment supersedes the original proposed 114/1513 production + 1/16 legacy split in sections 4, 7 and 8 below; those original sections remain historical for traceability. As required by the original plan, **stop before implementation pending explicit approval of this revised allocation**. No change to already-approved C1 one-setting and two-new-test-file envelope.

### Sweep evidence

Recovered previously supplied Industrial-Warfare-I2B2B.zip with archive comment 0a1abe98165b32af30ce1f4db8c32f8da82f4eda; reconstructed Git root tree SHA 41a269e94d110532f7751d5f163986e2e7e5e72e, identical to GitHub. Compared nontruncated recursive trees (1006 base blobs, 1037 current blobs, 48 changed paths, zero removed). Scanned 741 archived files matching .gd/.tscn/.tres/.godot/.ps1 and other common executable/config extensions, fetched all 30 current changed/new matching files (including scripts, test scripts and scenes), yielding full lexical coverage of 760 current tracked files of these types. Matched main_scene, cu438d6ipbh1t, ProjectSettings, ResourceUID. Verified exact assertion contexts at current HEAD and checked counts against immutable expanded manifest. No independent Godot execution or local developer clean-tree inspection. This is lexical source coverage, not proof against dynamically composed setting keys or runtime defects.

| Suite | Expected sections | Exact setting assertion |
|---|---:|---|
| main_construction_foundation_c5b_i1_test.tscn | 14 | .gd line 51: exact legacy UID |
| main_ordinary_construction_planning_c5b_i2a_test.tscn | 15 | .gd line 84: exact legacy UID |
| main_ordinary_construction_guarded_ownership_c5b_i2b1a_test.tscn | 16 | .gd line 100: exact legacy UID |
| main_ordinary_construction_production_readiness_c5b_i2c_c0_test.tscn | 16 | .gd lines 274–277: resolves UID then asserts legacy path |

All four must retain their original assertions; first three are rows 1/6, 1/7, 1/3 respectively in expanded manifest. Specialized drone C5B .gd lines 94–97 accepts any nonempty entry other than its own WRAPPER.resource_path and is not a blocker. Other explicit loads of original Main are not setting consumers. No additional setting-dependent blockers identified in the sweep.

### Revised exact proposed final matrix

- **Production configuration: 111 suites /1468 sections**, 111/1477 expanded manifest minus three entry-sensitive rows (45 sections) = 108/1432, then B interactive 16, F2 preview 8, C1 integration 12. Preserve expanded order for remaining rows; append B, F2 and C1. F5 manual 12/12 only with production entry.
- **Legacy-entry configuration: 4 suites /61 sections**, original expanded manifest order I2B1-A 16, I1 14, I2A 15, then C0 16. All unchanged suites in separate disposable worktree at exact C1 source checkpoint with only project.godot restored from accepted C0. Verify exact diff and preserve production worktree, no commit/push of temporary config. Never spoof settings, alter assertions, skip tests or count reruns as distinct.
- **Aggregate 115 suites /1529 expected sections**, across both configurations, not single-config evidence. Production subset 111/1468; legacy subset 4/61. Final manifests separately approved after isolated acceptance. Current distinct inventory 114/1517 unchanged; no new evidence claimed.

Approval requested only for revised allocation above. With explicit amendment approval, proceed with actual implementation under existing C1 approval without another broad audit; keep original project setting until then, perform narrow current HEAD/path checks, create new C1 12-section fixture and change only run/main_scene as already approved. Local F6 then genuine F5 manual gates, final manifest approval; no PR/merge, I3/I4 or expansion.

---

## 1. Evidence and scope

Accepted C0 runtime/test checkpoint `995bdcaf4116bee654819d50f691da6075de4289`; C0 closeout `9a9ec6b46ec5b388671c06f97acca388b1abdb62`. Developer-local isolated 16/16 and fresh focused compatibility 36/36 suites /517/517 expected sections (waves 15/254, 15/161, 6/102); combined fresh C0 37/37 /533/533. Distinct inventory 114/1517. Earlier I2C-B manual and full regression are historical, not fresh C0 or C1 evidence. Main protected at 7763828e076ec2663fa614fc7d927eff567723d3. Feature branch feature/e3d5c6f-stage-a-role-contracts only.

Read-only review at pinned C0: project.godot and original Main scene; full production entry scene and C adapter; C0 fixture startup/entry assertion and test helpers; targeted authority/driver and B adapter symbols; B and F2 test entry-setting references; nontruncated 1056-entry runtime tree; immutable 111/1477 expanded manifest and 3 appended existing suites. All 114 distinct scene paths found; expected total 1517, no C1 test file exists. Not an exhaustive search of all scripts/consumers, independent engine run, parser check or local tree inspection. No runtime or tests changed in this proposal.

## 2. Exact proposed activation

Current project.godot [application] run/main_scene="uid://cu438d6ipbh1t" resolves to original scenes/core/main.tscn, which has the same UID. On explicit C1 approval, change only this one setting to:

    run/main_scene="res://scenes/core/main_gameplay_c5b_i2c_c.tscn"

Production scene already inherits original Main and adds authored Hub, pickup/return dock, finite coverage network and allocator, logistics and builder role drones, one authority, reservation/logistics/staging/escrow/builder/recovery helpers, one interactive driver, construction HUD/generator control, and exact C WorldInteraction override. Inherited camera, ground, original selection/build/production HUD, ore deposit, world destruction service and moving zombie remain. Exact C adapter requires direct root scene path, registered owner and startup latch; authority/driver continue their existing exact-context admission. No launcher, wrapper, autoload, new runtime authority, duplicate driver, old-world activation, or changes to shared base. Preserve all C0 gameplay scripts and production scene. Existing four Main-derived scenes remain legacy/isolated.

Initial policy remains Press-only ordinary construction: finite Hub seed 15 ingots, capacity 40, bill 5, allocation demand 7, authored 18s work clock, one active site, real transport/escrow/commit/return, no replenishment or bill refund on destruction; existing other-building placement and manufacturing paths retained. No scope expansion, new economy, redesign, enemy removal or gameplay balancing in C1.

## 3. Exact file allowlist (requires explicit approval)

Modify ONLY project.godot one entry line. Add only:
- tests/main_ordinary_construction_main_integration_c5b_i2c_c1_test.gd
- tests/main_ordinary_construction_main_integration_c5b_i2c_c1_test.tscn
- Godot-generated new script UID companion if necessary (never reuse or hand-assign one).
Documentation changes separate. Do not edit original main.tscn, C0 scene/adapter/runtime, existing accepted tests or any existing manifest, other project settings, or Main branch. No new regression manifest until isolated acceptance and explicit final regression scope approval. If a concrete defect requires runtime or accepted-test changes, stop, report and obtain narrow corrective approval first.

Before edit: verify current branch HEAD, clean local tree, exact resource paths, pinned runtime equivalence, and scan all tracked sources/tests/tools for project-entry consumers (e.g. git grep -n -E 'application/run/main_scene|run/main_scene|cu438d6ipbh1t' -- '*.gd' '*.tscn' '*.godot' '*.ps1' '*.py'). Review matches for actual assumptions, not just harmless explicit legacy loads. Connector search is default-branch only; the complete feature-branch caller sweep remains a required pre-edit check. If unavailable, report limitation and do not claim it completed. Unexpected entry-setting dependencies require revised scope before activation. Proceed directly to coding after narrow checks once approved, not another broad architecture loop.

## 4. Material verification conflict — explicit decision required

Accepted C0 test script tests/main_ordinary_construction_production_readiness_c5b_i2c_c0_test.gd lines 274–277 resolves ProjectSettings.get_setting("application/run/main_scene") (including UID resolution) and asserts res://scenes/core/main.tscn. Section A explicitly proves the pre-cutover entry. Its unchanged assertion is incompatible with the intended C1 production configuration. An unmodified C0 test cannot pass that assertion under the new configuration. The original C1 proposal assumed a single-configuration 115/1529 regression; this is not possible as written while preserving the immutable C0 fixture.

Recommended option: preserve all accepted tests byte-for-byte and explicitly approve a two-configuration final verification matrix:
- Production configuration: 114 suites /1513 expected sections (111/1477 historical expanded manifest + B 16 + F2 8 + new C1 12). Run at one pinned C1 candidate commit with actual production project entry; normal F5 manual 12 scenarios at that same production configuration.
- Legacy-entry configuration: one unchanged C0 suite /16 sections, rerun in a separate disposable worktree at the SAME C1 candidate commit with ONLY project.godot restored from accepted C0 runtime. This verifies the original C0 pre-cutover contract plus its 16 runtime sections against otherwise identical files. Record candidate SHA, config SHA/blob difference, clean production worktree and isolated temporary worktree's single expected difference; never commit or push the temporary config, never use it for production F5/C1 testing. Verify exact diff and clean/dispose after results. Keep C0's original assertion, no runtime ProjectSettings spoof, skip, conditional pass, test edits or hidden override.
- Aggregate fresh matrix target 115/1529 across both explicitly identified configurations, NOT a single-configuration 115/1529 run. Production-only gate 114/1513. Combined C0 pre-cutover historical results remain at C0. If sweep finds further entry-sensitive suites, stop and amend this proposed matrix before approval/execution.

Alternative if a single-production-configuration 115/1529 run is non-negotiable: separate explicit authorization for a narrow accepted-test contract revision or a new successor fixture and revised inventory/accounting; not authorized or recommended here. Do not silently weaken/replace Section A or misreport a historical rerun as production acceptance.

## 5. New C1 isolated F6 fixture — 12 labeled sections A–L

Test scene res://tests/main_ordinary_construction_main_integration_c5b_i2c_c1_test.tscn. Expected footer: I2C-C1 MAIN INTEGRATION: 12/12 sections passed. A reads actual configured main_scene and resolves it; load that PackedScene, not a hardcoded substitute; install direct root/current_scene as in accepted C0 with runner as sibling only. Validate startup admission and live authored enemy before any documented positive-test isolation; real combat in required subtrials. No setting spoof, extra driver, direct ledger modification, synthetic time/power or replacement world. Test inputs exercise real adapter routing; real frame waits; explicit fault probes only for negative guards. Actual engine F5 startup separately proven in manual gate, not inferred from F6 harness. Fresh worlds for destructive probes; same world for required successors.

A. Config resolves to exact production scene; direct root/current scene, admitted authority, no debug launcher.
B. Original Main and four inherited legacy scenes excluded from production; one registered authority/driver, duplicate/foreign/hosted startup denied.
C. Real Hub/dock/roles, 15 stock, 40 capacity, finite network/allocator, actual generator and correct role identity; no duplicate seed.
D. Actual preview/rotation/selection/exit, collision/ground, Press instant/alternate and unsupported route guards, preserve ordinary non-Press placement.
E. E/Ctrl+E route, exact site/job/generation, competing/duplicate authorization denied, uncovered plan denial/cancel.
F. Physical pickup/cargo/stage/escrow and original logistics return; conservation, no magical transfer or premature work.
G. Finite 7-power/18s authored work with real slot/clock; actual Press activation and operating inventory, one commit of 5, site exit, return/retire.
H. Loaded/staged/sealed/active/paused cancellation with actual protected return, no duplicate refund and safe successors.
I. Actual generator loss, grant zero/frozen work, physical park, restoration and same-job fresh slot/resume; paused cancel.
J. Legitimate enemy destruction and guarded player demolition of operating committed Press with cargo, loss receipt/salvage, no construction refund, valid successor and cumulative conservation.
K. Legacy ordinary non-Press, conveyors, manufacturing, selection/camera/HUD and inherited enemy/damage/destruction behavior, no competing authority.
L. Same-world repeated missions, 15->10->5->0 and 0->5->10->15 committed; fourth denial, stale/foreign/fault rejection, physical cleanup and no reseed.

Developer-local full F6 acceptance required before adding one distinct suite /12 sections to 115/1529. No partial acceptance, no new inventory from compatibility reruns. Report first error and exact checkpoint if any.

## 6. Genuine F5 manual gate — 12 scenarios (separate, not additive)

M01 normal project launch, camera/HUD, live enemies and both roles; M02 placement/blueprint preview and rotation, invalid placement and instant Press denial; M03 covered authorization E/Ctrl+E, duplicate denial and uncovered cancel; M04 real visible logistics and custody; M05 finite grant and real build clock; M06 completed operational Press, conveyor connection, material flow and retire; M07 planned/unpicked/loaded cancel; M08 staged/sealed/active cancel and return; M09 generator off/on pause/return/resume and paused cancel; M10 legitimate zombie damage/destruction, loss/salvage and successor (postcommit-return race if reproducible; do not assert unobserved manual timing); M11 player demolition of committed Press, surviving production, repeated same-world missions to exhaustion; M12 other-building placement, belts/manufacturing, selection, combat/destruction and no unexpected quarantine. Capture positive/negative subtrials and warnings/errors. Normal F5 must retain live enemies; no Remote Inspector disabling enemy, fabricated grants or inventory. Fresh sessions where necessary for finite funds, same-world repetition where required. Manual acceptance remains separate. C1 candidate F5 only after explicit approval; original protected Main unchanged.

## 7. Final regression and closeout

Existing exact 114/1517 inventory validated as 111 rows/1477 from immutable tools/industrial_warfare_c5b_i2cb_expanded_compatibility.csv (blob 7e12671c1786e68971d9831dedfc1abee8c75d2d) plus B interactive 16, F2 preview 8, and C0 production readiness 16. Add C1 12 only after developer-local isolated acceptance. Proposed final manifest order: 111 existing rows in immutable order, then B, F2, C1 (production 114/1513), with C0 separate legacy-config row (1/16) under approved matrix; create separate new manifest(s) only after approval. No exclusions or double-counted coverage. Any other config-dependent caller must be resolved before final scope ratification. All evidence at pinned C1 source commit with explicit configuration differences only as approved. Stop on unexpected test failure or runtime drift; close C1 only after required automated matrix and genuine F5 12/12 accepted. PR/merge, I3/I4 and expansion separately gated.

## 8. Approval requested

Approve C1 implementation AND feature-branch project entry cutover within exact one-setting + two-new-test-file envelope (generated UID if needed), with C0 test preserved and the proposed explicit two-configuration final regression strategy, subject to narrow pre-edit entry-consumer sweep. This is not approval to merge or bypass tests. Stop for developer-local isolated 12/12 and manual verification and final manifest approval. Do not start until explicit developer approval. No runtime code, project settings or test changes made in this documentation-only proposal.
