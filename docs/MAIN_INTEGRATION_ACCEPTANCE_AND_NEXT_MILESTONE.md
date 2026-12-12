# Main integration acceptance and next gameplay milestone — 2026-12-11

## Decision: Main integration CLOSED / ACCEPTED

The developer explicitly approved the exact full feature-branch integration and confirmed applicable repository rules allow direct fast-forward. Main was advanced by a single non-force expected-SHA-guarded ref update from 7763828e076ec2663fa614fc7d927eff567723d3 to 4cc18872918f04863f3c951eabb0c46116330fe2. The resulting root tree is e199ea31b2e51d0eedf03d267138168841c35d5d. GitHub read-back verified exact candidate equality, feature branch retention, old Main recovery anchor, original main scene, production configuration, tests and manifests. Full approved scope: 643 ahead/0 behind; 247 files, 223 added, 24 modified, zero deleted. No PR, merge commit, force push, protection bypass or runtime edit.

Developer subsequently reported all six focused F5 scenarios passed, successful post-test verification and production configuration hash 8cddcd7737b7c7a1240ec6104892ec01c561f700, with factory gameplay screenshot. Final PowerShell evidence from E:/GameDev/industrial-warfare-main-verify:
- git rev-parse HEAD: 4cc18872918f04863f3c951eabb0c46116330fe2
- git rev-parse HEAD^{tree}: e199ea31b2e51d0eedf03d267138168841c35d5d

This resolves the outstanding checkpoint confirmation. The six approved scenarios are accepted on developer-local reported evidence: M01 normal startup, M02 placement/catalog, M03 physical logistics, M04 finite power/completion, M05 cancellation/recovery, M06 integrated factory operation. No independent Godot execution, raw log or local filesystem audit by assistant; the post-test configuration hash alone is not proof of all file cleanliness. No new full regression required for identical integrated tree absent substantive discrepancies. Detailed administrative branch protection endpoint remained unavailable; owner policy confirmation retained. Candidate CI had no check runs; no CI pass claimed.

## Preserved acceptance and anchors

- Final two-configuration regression: 116/116 suites, 1536/1536 expected sections (production 112/1475, legacy 4/61).
- Distinct accepted inventory: 116 suites /1536 expected sections, unchanged.
- Targeted automated: 42/520; genuine F5: 12/12; resource audit: 11/11; controlled cleanup: 10/10.
- Main focused F5: 6/6, separately recorded, not additive to automated inventory.
- Accepted runtime: 8217058c58efd89244875dfa7b1b26c1757770bc.
- Integrated Main and preserved feature/e3d5c6f-stage-a-role-contracts: 4cc18872918f04863f3c951eabb0c46116330fe2; root tree e199ea31b2e51d0eedf03d267138168841c35d5d.
- Original Main rollback anchor: 7763828e076ec2663fa614fc7d927eff567723d3; tree b4155c1d35d43e539a3468c6353ae79cf5fa55bd.
- Original main.tscn blob 194741e71d3356f51948255f184f3fd7295bdeaa; production config blob 8cddcd7737b7c7a1240ec6104892ec01c561f700; production scene blob bf5d284c196d7b06f036f0903e4fbf17e5a314e1.
- Production entry res://scenes/core/main_gameplay_c5b_i2c_c.tscn.
- Previous integration proposal and historical acceptance records remain immutable. This record supersedes their pending integration status. It is recorded on a new Main-derived development branch to preserve both exact accepted refs.

## Next gameplay milestone: Universal Timed Construction — READY FOR SCOPING, NOT IMPLEMENTATION APPROVAL

Developer asked whether restoring build timers for all buildings and working on building power should be next. Recommended sequence: (1) universal timed construction reusing the accepted builder/logistics authority, (2) usable generation and power distribution, (3) operational machine power, (4) broader physical construction bills and sustainable economy, (5) working factory defense. These are proposed ordering and design decisions, not implementation authorization.

Start with a bounded source audit and concrete implementation scope for normal Direct Build and Blueprint mode. Reuse existing BuildingDefinition.construction_seconds, canonical definitions, legitimate site ownership, power, cancellation and retirement; no parallel timer/driver, no weakening accepted Press safeguards. Existing definitions include belt 2s, pole 6s, storage 10s, extractor 12s, turret 15s, smelter 16s, Press 18s. Inspect remaining catalog definitions and distinguish exposed from prototype-only buildings. Plan how mixed-material bills and the 15-ingot starter economy avoid a bootstrap deadlock before mandatory material costs expand. Determine explicit policy for passive belts/storage, generator/pole construction and shared finite power. Preserve historical tests; plan targeted tests for new behavior and explicitly distinguish legacy configuration/behavior checks from production changes.

No runtime, tests, configuration or historical manifests modified by this closeout. No next-stage implementation, Main ref update, PR or merge authorized. The next milestone's proposed exact scope and verification plan require developer approval.
