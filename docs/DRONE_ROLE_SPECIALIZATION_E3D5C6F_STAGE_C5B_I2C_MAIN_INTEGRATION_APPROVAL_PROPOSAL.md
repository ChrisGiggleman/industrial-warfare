# Exact Main integration approval proposal — NOT AUTHORIZED (2026-12-11)

## Candidate and scope
Repository ChrisGiggleman/industrial-warfare. Source feature/e3d5c6f-stage-a-role-contracts. Candidate is exactly the commit introducing this document (not a moving branch name); candidate tree is that commit's root tree. Parent a6657c5dc34e41e079da98d67d5cd30127928ce5, parent tree e309567fefff5e6c81c74e82c5d92cf0fd9d0c3a. Exact resulting commit and tree IDs are supplied after creation in the developer-facing approval request; do not substitute another commit. Protected destination main 7763828e076ec2663fa614fc7d927eff567723d3, tree b4155c1d35d43e539a3468c6353ae79cf5fa55bd. Pinned gameplay runtime 8217058c58efd89244875dfa7b1b26c1757770bc. Prior comparison 642 ahead, 0 behind, merge base exactly protected Main; expected candidate 643 ahead, 0 behind. Full candidate-to-Main delta: 247 paths, 223 added, 24 modified, zero deleted; docs 80, scripts 45, scenes 9, tests 86, tools 26, project.godot 1. Seven existing documentation files modified and this proposal added relative to parent. Full path inventory below; this is a tree inventory, not a line-by-line security review of all history or all 247 files. Prior recursive path scan found no changed .uid/.import/.translation/.godot paths or obvious credential filenames; no content-level secret scan claimed. No local generated data or temporary legacy config authorized. No scope narrowing or runtime editing.

## Evidence and invariant hashes
Combined developer-local fresh regression accepted 116/116 /1536/1536 (production 112/112 /1475/1475; legacy 4/4 /61/61). Distinct inventory 116/1536, targeted 42/520, genuine F5 12/12, supplemental 7/77 outside inventory. Static production resource audit 11/11 approved; runtime UID cache and serialization timing limitations retained. Developer confirms cleanup 10/10, all 11 resources backed up/restored, clean tracked/staged production at parent, config hash verified, restored legacy worktree safely retained. No independent Godot execution or local inspection. No additional full regression unless substantive discrepancy found.
- Original scenes/core/main.tscn: 194741e71d3356f51948255f184f3fd7295bdeaa, unchanged from Main.
- Accepted production project.godot: 8cddcd7737b7c7a1240ec6104892ec01c561f700; entry res://scenes/core/main_gameplay_c5b_i2c_c.tscn, scene blob bf5d284c196d7b06f036f0903e4fbf17e5a314e1. Old Main config 448ebf3578229d3d030289f825157060b0128681, entry uid://cu438d6ipbh1t. Intentional adoption of already accepted production entry; original scene remains unmodified.
- Approved production manifest 46c71847a572da9f8912931aaa10c294c3c4fad8; approved legacy 018271a3e67d13551c54760916b3a259c29ab97d; proposed production c890c79ac0ccf919d26a29e850b19e7b8e421314; proposed legacy c1ce402c13ee30009bb22642d3d0c79b4ab28221. All other tests/manifests and runtime files preserved.

## Repository protection and CI
Observed GitHub branch metadata: main and feature protected=false, protection.enabled=false, required status enforcement off and zero contexts/checks; repo rulesets list empty. Detailed main protection request returned 403 (integration lacks access), effective rules/branches/main endpoint rejected by connector. Therefore full applicable policy not confirmed; owner must check Settings > Branches and Settings > Rules > Rulesets (including inherited rules), required reviews/checks, signed commits, merge queues and push restrictions, explicitly confirm direct fast-forward is permitted or report requirements. Do not bypass even if connector can write. Parent commit check-runs 0, combined status pending with zero statuses; no workflows in parent tree, no CI pass claimed. Recheck exact final candidate checks and refs before action. If checks required, satisfy them normally; if PR required, stop and prepare a separately approved PR plan, not automatic fallback.

## Proposed execution — only after explicit approval and policy confirmation
1. Re-read main and feature refs and exact root trees; confirm Main still 7763828e076ec2663fa614fc7d927eff567723d3, feature exactly approved candidate, merge base Main, full delta and all protected hashes; stop for any mismatch, missing permissions, unreviewed scope or failing required checks. Confirm no unrelated content or secret concerns raised in full scope review.
2. Prefer a single non-force expected-SHA guarded fast-forward of main to the approved candidate commit if allowed. Do not create PR, merge commit, squash, cherry-pick, alter runtime, force push, delete branches or change rules. Do not alter local development checkout. Preserve feature branch and old Main SHA as recovery anchors.
3. Read back main and verify exact candidate commit and root tree, original main scene, production entry, accepted tests and manifest hashes. Verify no unexpected ref changes. If anything mismatches, stop and report; no automatic corrective mutation.
4. Prepare a separate clean detached Main-derived local verification checkout at exact integrated commit (choose unused path after inspecting existing worktrees); verify root tree, tracked cleanliness, project config and Godot 4.6.2 Stable. Do not use legacy configuration. Execute focused F5 smoke below. Record developer results separately; do not inflate prior accepted counts or declare integration accepted before smoke evidence.

## Proposed focused post-integration F5 smoke (new, not yet executed)
M01: F5 opens normal production gameplay, expected HUD and world, no unexpected errors, not isolated sandbox.
M02: ordinary build catalog/hotbar, placement preview and valid/invalid placement, verify conveyor adjacency permits the previously accepted placement behavior.
M03: normal construction authorization, reservation, physical material pickup/delivery and staged material, no duplicate charge or invisible delivery.
M04: finite power and worker progression, pause/resume during power interruption, one building completes and activates; check drone return/reuse and material commitment.
M05: cancel a separate active construction before completion, material recovery/return and no ghost site or duplication; authorize successor.
M06: completed ammunition press, conveyor and storage flow, recipe input/output and functional ordinary gameplay (defense interaction as appropriate), no unexpected errors.
Use normal F5 controls and ordinary gameplay, record actual observations/errors and post-test tracked diff. These six smoke scenarios are proposed integration checks, not replacement for 12/12 accepted manual verification or a new full regression. Stop on failures; inspect scope and decide targeted versus broader verification only if substantive differences arise.

## Rollback
Retain immutable old Main 7763828e076ec2663fa614fc7d927eff567723d3 and candidate SHA/tree. On unexpected integration or smoke failure halt, collect evidence and request separate rollback approval. Prefer a new forward revert/recovery commit whose tree equals pre-integration Main, parent current integrated Main, subject to policy, verified tree equality and expected-head lease; if additional Main commits exist, do not blindly overwrite them, review a scoped revert instead. Preserve feature candidate and all acceptance records. No automatic reset, force push, history rewrite or protection bypass.

## Full path inventory (Main to proposed candidate)
- modified docs/DEVLOG.md
- modified docs/DRONE_CONSTRUCTION_LOGISTICS.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_A.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B1.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B2.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B3.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B4_CLOSEOUT.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B4_REGRESSION.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C_PROPOSAL.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C0_C1.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C1_COMPATIBILITY.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C2_COMPATIBILITY.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C2_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C3_COMPATIBILITY.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C3_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C4_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C4A_COMPATIBILITY.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C4B_COMPATIBILITY.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C4B_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_A_MANUAL_VERIFICATION.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_B_MANUAL_VERIFICATION.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_B_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_C_COMPATIBILITY.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_C_FINAL_MANUAL_VERIFICATION.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_D_READINESS_REVIEW_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_D_READINESS_REVIEW.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I1_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2A_F1_B0_DIAGNOSTICS.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2A_F1_GROUND_SUPPORT_AUDIT.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2A_F1_RESOLUTION.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_B_COMPATIBILITY_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_B_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_C_COMPATIBILITY.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_C_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_D_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_FINAL_REGRESSION.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B2_A_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B2_A_REGRESSION_PROPOSAL.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B2_B_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B2_C_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B2_D_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B2_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2C_B_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2C_C_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2C_C1_F5_MANUAL.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2C_C1_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2C_C1R_FINAL_REGRESSION_APPROVED.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2C_C1R_FINAL_REGRESSION_PROPOSAL.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2C_C1R_RECOVERY.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2C_FINAL_CLOSEOUT.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2C_MAIN_INTEGRATION_APPROVAL_PROPOSAL.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2C_MAIN_INTEGRATION_READINESS.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2C_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_REVISED_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_AUDIT.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B1_COMPATIBILITY.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B1.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2A_COMPATIBILITY.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2B_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2B1_COMPATIBILITY.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2B2_COMPATIBILITY.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2B2_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2B3_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2B3A_COMPATIBILITY.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2B3B_COMPATIBILITY.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2B3B_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2C_COMPATIBILITY.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2C_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B3_PLAN.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B3D_COMPATIBILITY.md
- added docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_C_REGRESSION.md
- modified docs/FUTURE_FEATURES.md
- modified docs/HANDOFF.md
- modified docs/ROADMAP.md
- modified project.godot
- added scenes/core/isolated_power_extension_c5p_b3.tscn
- added scenes/core/main_gameplay_c5b_i2c_c.tscn
- added scenes/core/playable_main_construction_foundation_c5b_i1.tscn
- added scenes/core/playable_main_ordinary_construction_c5b_i2.tscn
- added scenes/core/playable_main_ordinary_construction_c5b_i2b.tscn
- added scenes/core/playable_main_ordinary_construction_c5b_i2c.tscn
- added scenes/core/playable_power_extension_verification_e3d5c6f_c5b_b.tscn
- added scenes/core/playable_specialized_drone_verification_e3d5c6f_c5b.tscn
- added scenes/core/playable_specialized_drones_e3d5c6f.tscn
- modified scripts/components/blueprint_construction_material_escrow.gd
- modified scripts/components/blueprint_construction_slot_scheduler.gd
- added scripts/components/bounded_power_extension_policy_c5p_b3a.gd
- modified scripts/components/construction_job.gd
- modified scripts/components/construction_lifecycle.gd
- modified scripts/components/construction_power_coverage_network.gd
- modified scripts/components/construction_site.gd
- added scripts/components/guarded_power_extension_job_c5p_b3b.gd
- added scripts/components/power_extension_escrow_c5p_b3b.gd
- added scripts/components/power_extension_logistics_drone_c5p_b3b.gd
- added scripts/components/power_extension_slot_scheduler_c5p_b3b.gd
- modified scripts/components/prototype_cancelled_site_custody_audit.gd
- modified scripts/components/prototype_cancelled_site_recovery_transport.gd
- modified scripts/components/prototype_construction_power_allocator.gd
- modified scripts/components/prototype_construction_worker_drone.gd
- modified scripts/components/prototype_drone_hub_charging.gd
- modified scripts/components/prototype_drone_return_reservations.gd
- modified scripts/components/prototype_drone_storage_discovery.gd
- modified scripts/components/prototype_drone_supplier_reservations.gd
- added scripts/components/specialized_drone_power_authorization_c5p_b2a.gd
- added scripts/components/specialized_drone_role_contracts_e3d5c6f.gd
- modified scripts/components/world_destruction_service.gd
- modified scripts/components/zombie_approach_component.gd
- modified scripts/components/zombie_melee_component.gd
- added scripts/ui/main_construction_builder_c5b_i2b2b.gd
- added scripts/ui/main_construction_escrow_c5b_i2b2a.gd
- added scripts/ui/main_construction_foundation_c5b_i1.gd
- added scripts/ui/main_construction_logistics_c5b_i2b.gd
- added scripts/ui/main_construction_recovery_c5b_i2c.gd
- added scripts/ui/main_construction_reservations_c5b_i2b.gd
- added scripts/ui/main_construction_staging_c5b_i2b.gd
- added scripts/ui/main_ordinary_construction_authority_c5b_i2.gd
- added scripts/ui/main_ordinary_construction_authority_c5b_i2b.gd
- added scripts/ui/main_ordinary_construction_driver_c5b_i2c.gd
- added scripts/ui/main_ordinary_construction_interaction_c5b_i2.gd
- added scripts/ui/main_ordinary_construction_interaction_c5b_i2b.gd
- added scripts/ui/main_ordinary_construction_interaction_c5b_i2c_c.gd
- added scripts/ui/main_ordinary_construction_interaction_c5b_i2c.gd
- added scripts/ui/playable_power_extension_verification_e3d5c6f_c5b_b.gd
- added scripts/ui/playable_specialized_drone_verification_e3d5c6f_c5b.gd
- added scripts/ui/playable_specialized_drones_e3d5c6f.gd
- added scripts/ui/power_extension_owner_c5p_b3b.gd
- added scripts/ui/specialized_drone_builder_e3d5c6f_b3.gd
- added scripts/ui/specialized_drone_logistics_e3d5c6f_b2.gd
- modified scripts/world_interaction.gd
- added tests/bounded_power_extension_placement_e3d5c6f_c5p_b3a_test.gd
- added tests/bounded_power_extension_placement_e3d5c6f_c5p_b3a_test.tscn
- added tests/main_construction_foundation_c5b_i1_test.gd
- added tests/main_construction_foundation_c5b_i1_test.tscn
- added tests/main_ground_support_diagnostics_c5b_i2a_f1_test.gd
- added tests/main_ground_support_diagnostics_c5b_i2a_f1_test.tscn
- added tests/main_ordinary_construction_builder_c5b_i2b2b_test.gd
- added tests/main_ordinary_construction_builder_c5b_i2b2b_test.tscn
- added tests/main_ordinary_construction_completion_c5b_i2b2c_test.gd
- added tests/main_ordinary_construction_completion_c5b_i2b2c_test.tscn
- added tests/main_ordinary_construction_escrow_c5b_i2b2a_test.gd
- added tests/main_ordinary_construction_escrow_c5b_i2b2a_test.tscn
- added tests/main_ordinary_construction_f5_recovery_c5b_i2c_c1r_test.gd
- added tests/main_ordinary_construction_f5_recovery_c5b_i2c_c1r_test.tscn
- added tests/main_ordinary_construction_guarded_ownership_c5b_i2b1a_test.gd
- added tests/main_ordinary_construction_guarded_ownership_c5b_i2b1a_test.tscn
- added tests/main_ordinary_construction_interactive_c5b_i2c_test.gd
- added tests/main_ordinary_construction_interactive_c5b_i2c_test.tscn
- added tests/main_ordinary_construction_main_integration_c5b_i2c_c1_test.gd
- added tests/main_ordinary_construction_main_integration_c5b_i2c_c1_test.tscn
- added tests/main_ordinary_construction_material_reservation_c5b_i2b1b_test.gd
- added tests/main_ordinary_construction_material_reservation_c5b_i2b1b_test.tscn
- added tests/main_ordinary_construction_physical_logistics_c5b_i2b1c_test.gd
- added tests/main_ordinary_construction_physical_logistics_c5b_i2b1c_test.tscn
- added tests/main_ordinary_construction_physical_return_c5b_i2b1d_test.gd
- added tests/main_ordinary_construction_physical_return_c5b_i2b1d_test.tscn
- added tests/main_ordinary_construction_planning_c5b_i2a_test.gd
- added tests/main_ordinary_construction_planning_c5b_i2a_test.tscn
- added tests/main_ordinary_construction_preview_c5b_i2c_f2_test.gd
- added tests/main_ordinary_construction_preview_c5b_i2c_f2_test.tscn
- added tests/main_ordinary_construction_production_readiness_c5b_i2c_c0_test.gd
- added tests/main_ordinary_construction_production_readiness_c5b_i2c_c0_test.tscn
- added tests/main_ordinary_construction_recovery_c5b_i2c_test.gd
- added tests/main_ordinary_construction_recovery_c5b_i2c_test.tscn
- added tests/power_extension_builder_e3d5c6f_c5p_b3b2_test.gd
- added tests/power_extension_builder_e3d5c6f_c5p_b3b2_test.tscn
- added tests/power_extension_cancel_recovery_e3d5c6f_c5p_b3c2_test.gd
- added tests/power_extension_cancel_recovery_e3d5c6f_c5p_b3c2_test.tscn
- added tests/power_extension_completion_e3d5c6f_c5p_b3c1_test.gd
- added tests/power_extension_completion_e3d5c6f_c5p_b3c1_test.tscn
- added tests/power_extension_logistics_e3d5c6f_c5p_b3b1_test.gd
- added tests/power_extension_logistics_e3d5c6f_c5p_b3b1_test.tscn
- added tests/power_extension_sequential_e3d5c6f_c5p_b3c3_test.gd
- added tests/power_extension_sequential_e3d5c6f_c5p_b3c3_test.tscn
- added tests/power_extension_verification_e3d5c6f_c5b_b_test.gd
- added tests/power_extension_verification_e3d5c6f_c5b_b_test.tscn
- added tests/specialized_drone_battery_independent_e3d5c6f_c5p_b1_test.gd
- added tests/specialized_drone_battery_independent_e3d5c6f_c5p_b1_test.tscn
- added tests/specialized_drone_builder_blackout_e3d5c6f_c4a_test.gd
- added tests/specialized_drone_builder_blackout_e3d5c6f_c4a_test.tscn
- added tests/specialized_drone_builder_cancel_e3d5c6f_c4b_test.gd
- added tests/specialized_drone_builder_cancel_e3d5c6f_c4b_test.tscn
- added tests/specialized_drone_builder_e3d5c6f_b3_test.gd
- added tests/specialized_drone_builder_e3d5c6f_b3_test.tscn
- added tests/specialized_drone_construction_power_e3d5c6f_c5p_b2c_edge_test.gd
- added tests/specialized_drone_construction_power_e3d5c6f_c5p_b2c_edge_test.tscn
- added tests/specialized_drone_construction_power_e3d5c6f_c5p_b2c_foundation_test.gd
- added tests/specialized_drone_construction_power_e3d5c6f_c5p_b2c_foundation_test.tscn
- added tests/specialized_drone_construction_power_e3d5c6f_c5p_b2c_runtime_test.gd
- added tests/specialized_drone_construction_power_e3d5c6f_c5p_b2c_runtime_test.tscn
- added tests/specialized_drone_empty_suspension_e3d5c6f_c5p_b2b1_test.gd
- added tests/specialized_drone_empty_suspension_e3d5c6f_c5p_b2b1_test.tscn
- added tests/specialized_drone_handoff_e3d5c6f_stage_a_test.gd
- added tests/specialized_drone_handoff_e3d5c6f_stage_a_test.tscn
- added tests/specialized_drone_loaded_cancel_e3d5c6f_c2_test.gd
- added tests/specialized_drone_loaded_cancel_e3d5c6f_c2_test.tscn
- added tests/specialized_drone_loaded_suspension_e3d5c6f_c5p_b2b2_test.gd
- added tests/specialized_drone_loaded_suspension_e3d5c6f_c5p_b2b2_test.tscn
- added tests/specialized_drone_logistics_e3d5c6f_b2_test.gd
- added tests/specialized_drone_logistics_e3d5c6f_b2_test.tscn
- added tests/specialized_drone_power_authorization_e3d5c6f_c5p_b2a_test.gd
- added tests/specialized_drone_power_authorization_e3d5c6f_c5p_b2a_test.tscn
- added tests/specialized_drone_powered_handoff_e3d5c6f_c5p_b2b3b_test.gd
- added tests/specialized_drone_powered_handoff_e3d5c6f_c5p_b2b3b_test.tscn
- added tests/specialized_drone_pre_pickup_cancel_e3d5c6f_c1_test.gd
- added tests/specialized_drone_pre_pickup_cancel_e3d5c6f_c1_test.tscn
- added tests/specialized_drone_role_guards_e3d5c6f_stage_a_test.gd
- added tests/specialized_drone_role_guards_e3d5c6f_stage_a_test.tscn
- added tests/specialized_drone_single_owner_e3d5c6f_b1_test.gd
- added tests/specialized_drone_single_owner_e3d5c6f_b1_test.tscn
- added tests/specialized_drone_staged_custody_e3d5c6f_c5p_b2b3a_test.gd
- added tests/specialized_drone_staged_custody_e3d5c6f_c5p_b2b3a_test.tscn
- added tests/specialized_drone_staging_recovery_e3d5c6f_c3_test.gd
- added tests/specialized_drone_staging_recovery_e3d5c6f_c3_test.tscn
- added tests/specialized_drone_verification_e3d5c6f_c5b_test.gd
- added tests/specialized_drone_verification_e3d5c6f_c5b_test.tscn
- added tools/industrial_warfare_c5b_i2b1_final_regression.csv
- added tools/industrial_warfare_c5b_i2b1c_targeted_compatibility.csv
- added tools/industrial_warfare_c5b_i2b2a_approved_regression.csv
- added tools/industrial_warfare_c5b_i2b2a_proposed_regression.csv
- added tools/industrial_warfare_c5b_i2b2b_focused_compatibility.csv
- added tools/industrial_warfare_c5b_i2b2c_focused_compatibility.csv
- added tools/industrial_warfare_c5b_i2b2d_proposed_regression.csv
- added tools/industrial_warfare_c5b_i2c_c1r_final_legacy_approved.csv
- added tools/industrial_warfare_c5b_i2c_c1r_final_legacy_proposed.csv
- added tools/industrial_warfare_c5b_i2c_c1r_final_production_approved.csv
- added tools/industrial_warfare_c5b_i2c_c1r_final_production_proposed.csv
- added tools/industrial_warfare_c5b_i2c_c1r_legacy_compatibility.csv
- added tools/industrial_warfare_c5b_i2c_c1r_supplemental_compatibility.csv
- added tools/industrial_warfare_c5b_i2c_c1r_targeted_compatibility.csv
- added tools/industrial_warfare_c5b_i2ca_focused_compatibility.csv
- added tools/industrial_warfare_c5b_i2cb_expanded_compatibility.csv
- added tools/industrial_warfare_c5b_i2cc0_focused_compatibility.csv
- added tools/specialized_drones_e3d5c6f_c1_compatibility.csv
- added tools/specialized_drones_e3d5c6f_c2_compatibility.csv
- added tools/specialized_drones_e3d5c6f_c3_compatibility.csv
- added tools/specialized_drones_e3d5c6f_c4a_compatibility.csv
- added tools/specialized_drones_e3d5c6f_c4b_compatibility.csv
- added tools/specialized_drones_e3d5c6f_c5b_c_targeted_compatibility.csv
- added tools/specialized_drones_e3d5c6f_c5p_c_99_suite_regression.csv
- added tools/specialized_drones_e3d5c6f_stage_b4_68_suite_regression.csv
- added tools/specialized_drones_e3d5c6f_stage_c5_73_suite_regression.csv

## Decision
No integration, PR or merge performed. Approve exact candidate and root tree only after reviewing full scope and confirming applicable repository policy. Any alternative integration method needs separate approval.
