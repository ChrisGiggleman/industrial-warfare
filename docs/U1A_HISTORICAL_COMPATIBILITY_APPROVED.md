# U1A historical compatibility — APPROVED; production Wave 1 ready (2026-12-13)

Developer explicitly approves exact proposal d6147878bf4d4f70cf8d9cb5fa8e68156b37e75f, all 116 historical suites /1536 expected sections against accepted runtime 942b0cd65273fb808be6f2d2ac0fc0c286c44a9a. Fresh progress 0/116 /0/1536, production 0/112 /0/1475, legacy 0/4 /0/61. Distinct accepted inventory 120/1564, U1A isolated 4/28 and genuine F5 6/6 unchanged. Approved separate manifests mirror proposed row order, scene, count, configuration, runtime and config source exactly; only status changes to approved_pending_execution. Validated 116 unique scene names and Wave 1 15/254; proposal previously verified paths present. No historical or proposed manifest mutation. Main and prior branch verified at 4cc18872918f04863f3c951eabb0c46116330fe2. No engine execution or local worktree creation claimed.

## Local setup

Close Godot; run the following PowerShell in a normal terminal. This creates two NEW detached worktrees only; if either path exists or tracked source changes are present, stop and report, do not delete or overwrite anything. On partial setup failure retain the new worktree and report the error; do not rerun blindly. Only project.godot is restored locally, never staged or pushed. Review status and exact one-line entry diff before proceeding. Generated untracked files must be reviewed separately, not deleted indiscriminately.

```powershell
$ErrorActionPreference = 'Stop'
$Source = 'E:\GameDev\industrial-warfare-u1a-verify'
$Runtime = '942b0cd65273fb808be6f2d2ac0fc0c286c44a9a'
$ProdSource = '4cc18872918f04863f3c951eabb0c46116330fe2'
$LegacySource = '995bdcaf4116bee654819d50f691da6075de4289'
$Prod = 'E:\GameDev\industrial-warfare-u1a-historical-production'
$Legacy = 'E:\GameDev\industrial-warfare-u1a-historical-legacy'
$U1ABlob = '38fe5557a3fe88f7c60bb2343386b3509bf057a3'
$ProdBlob = '8cddcd7737b7c7a1240ec6104892ec01c561f700'
$LegacyBlob = '448ebf3578229d3d030289f825157060b0128681'

function Git-Checked {
    & git @args
    if ($LASTEXITCODE -ne 0) { throw "Git failed: $args" }
}

function Test-HistoricalWorktree {
    param([string]$Dir, [string]$Blob)
    if ((Git-Checked -C $Dir rev-parse HEAD).Trim() -ne $Runtime) {
        throw "Wrong runtime: $Dir"
    }
    $actual = (Git-Checked -C $Dir hash-object --path=project.godot project.godot).Trim()
    if ($actual -ne $Blob) { throw "Wrong configuration: $Dir" }
    $changed = @(Git-Checked -C $Dir diff --name-only)
    if ($changed.Count -ne 1 -or $changed[0] -ne 'project.godot') {
        throw "Unexpected tracked changes: $Dir"
    }
    if (@(Git-Checked -C $Dir diff --cached --name-only).Count -ne 0) {
        throw "Unexpected staged changes: $Dir"
    }
    Git-Checked -C $Dir diff -- project.godot
    Git-Checked -C $Dir status --short
}

if (-not (Test-Path -LiteralPath $Source -PathType Container)) {
    throw 'U1A source checkout not found.'
}
if ((Git-Checked -C $Source rev-parse HEAD).Trim() -ne $Runtime) {
    throw 'Source checkout must be at the accepted U1A runtime.'
}
if (@(Git-Checked -C $Source status --porcelain --untracked-files=no).Count -ne 0) {
    throw 'Source has tracked or staged changes. Stop and review.'
}
if ((Git-Checked -C $Source hash-object --path=project.godot project.godot).Trim() -ne $U1ABlob) {
    throw 'U1A configuration mismatch.'
}
if ((Test-Path -LiteralPath $Prod) -or (Test-Path -LiteralPath $Legacy)) {
    throw 'A destination already exists. Do not overwrite or reuse it.'
}

Git-Checked -C $Source fetch origin
if ((Git-Checked -C $Source rev-parse "${ProdSource}:project.godot").Trim() -ne $ProdBlob) {
    throw 'Historical production source mismatch.'
}
if ((Git-Checked -C $Source rev-parse "${LegacySource}:project.godot").Trim() -ne $LegacyBlob) {
    throw 'Historical legacy source mismatch.'
}

Git-Checked -C $Source worktree add --detach $Prod $Runtime
Git-Checked -C $Prod restore "--source=$ProdSource" --worktree -- project.godot
Test-HistoricalWorktree -Dir $Prod -Blob $ProdBlob

Git-Checked -C $Source worktree add --detach $Legacy $Runtime
Git-Checked -C $Legacy restore "--source=$LegacySource" --worktree -- project.godot
Test-HistoricalWorktree -Dir $Legacy -Blob $LegacyBlob

if ((Git-Checked -C $Source rev-parse HEAD).Trim() -ne $Runtime -or
    @(Git-Checked -C $Source status --porcelain --untracked-files=no).Count -ne 0 -or
    (Git-Checked -C $Source hash-object --path=project.godot project.godot).Trim() -ne $U1ABlob) {
    throw 'Source checkout changed unexpectedly.'
}
Write-Host 'Verified both historical worktrees. Open production only for Wave 1.'
```

Use Godot 4.6.2 Stable, Forward+/Jolt. Import/open E:\GameDev\industrial-warfare-u1a-historical-production\project.godot only for waves 1–8; legacy stays closed until production accepted. For each scene open exact path then F6 (not F5). Capture complete passing output and any unexpected error/warning, stop on first substantive failure. At end of wave close Godot and run Test-HistoricalWorktree -Dir $Prod -Blob $ProdBlob in same PowerShell session; if session lost, reinitialize variables and function only, not worktree creation. Review untracked metadata and one-line config diff. Report any serialization changes rather than restoring without audit. Do not change accepted tests. If correction necessary, review scope and revalidation before continuing.

## Wave 1 navigator — 15 suites /254 expected sections

| Order | Scene | Sections |
|---:|---|---:|
| 1 | res://tests/main_ordinary_construction_escrow_c5b_i2b2a_test.tscn | 18 |
| 2 | res://tests/main_ordinary_construction_physical_return_c5b_i2b1d_test.tscn | 16 |
| 3 | res://tests/main_ordinary_construction_material_reservation_c5b_i2b1b_test.tscn | 16 |
| 4 | res://tests/main_ordinary_construction_physical_logistics_c5b_i2b1c_test.tscn | 16 |
| 5 | res://tests/prototype_drone_worker_readiness_e3d5c4v_test.tscn | 21 |
| 6 | res://tests/blueprint_construction_material_escrow_e3d5c2a_test.tscn | 16 |
| 7 | res://tests/blueprint_material_staging_e3d5c4c_test.tscn | 16 |
| 8 | res://tests/blueprint_physical_staging_e3d5c4d_test.tscn | 16 |
| 9 | res://tests/blueprint_site_staging_ownership_e3d5c4h_test.tscn | 16 |
| 10 | res://tests/finite_construction_power_e3d5c3b2_test.tscn | 18 |
| 11 | res://tests/specialized_drone_staging_recovery_e3d5c6f_c3_test.tscn | 18 |
| 12 | res://tests/blueprint_owned_readiness_e3d5c4r_test.tscn | 18 |
| 13 | res://tests/construction_readiness_coordinator_e3d5c3c1_test.tscn | 18 |
| 14 | res://tests/blueprint_construction_readiness_e3d5c1_test.tscn | 15 |
| 15 | res://tests/prototype_construction_worker_drone_e3d5c4u_test.tscn | 16 |

After all pass and post-wave configuration check, report developer-local Wave 1 15/254 with exact runtime/config, notes and any unexpected debugger entries. Fresh progress then 15/112 production and 15/116 combined subject to acceptance; distinct inventory remains 120/1564. Subsequent waves as approved proposal (15/260,15/200,15/169,15/173,15/169,15/145,7/105, legacy 4/61). No U1B, PR, merge, Main/prior branch changes or unrelated implementation.
