# Camera and player controls v0.1 | Provisional developer candidate

Approved PC01–PC11 C. Await genuine F5 results and explicit camera acceptance. [OP05 accepted](OP05_ACCEPTANCE.md) with 160 distinct suites and 1,750 expected sections. [Normal radius 9](OP05_RADIUS9.md) at 3a6dbadec516f74be73ea76e10c95bd405352f31 tree 2b322843f0a79144b1e9079ac8aeb9d44ab22416. This adds one provisional suite of twelve expected sections only.

Runtime cf795a06d831a6c4cdcce3fc6c7086b66481931b tree 621cf024309fb2449ebc77d3b4a6059c01d638f1. Tests 36e725953341a897fae3ad0478606518dbe705d7 tree 8c5c56b89c2024927f92fd371d2e306b30c31318.

## Controls and provisional tuning

The inherited P5C CameraRig uses scripts/commander_camera.gd. Tune the following on the controller. No input map or saved game changes. main_gameplay_p5c.tscn also adds an initially hidden warning. p2a_commander.gd routes movement to existing physical walk and retains old scenes' control path. main_ordinary_construction_interaction_c5b_i2b.gd hands off on actual Build transitions. No combat, economy, visibility, electrical, custody, authority, camera progression or communications policy edits.

|Mode|Control or value|
|---|---|
|Normal|Camera-relative physical WASD or arrows. Existing commander speed 4. Exponential camera follow rate 14 per second, starting distance 14, limits 8–20.|
|Build|B enters. WASD pans at 13 units/s with normalized diagonal and a circular 13.5-unit ground tether around the physical commander. Starting distance 18, limits 10–28. Same two-unit wheel steps in both modes.|
|Exit|B or right click. Immediate movement ownership, smoothstep return over 0.32 s. Release and press held directions again after switching. Zoom preferences persist separately within the session.|
|Planning|O electric overlay, 1–9 or 0 select, R rotate, P blueprint/direct, left click place, E authorize under cursor, Ctrl+E all, X cancel, Delete demolition tool. Existing placement and power checks remain authoritative.|
|Interactions|Hold F at ore, G deposit near Hub, U collect nearby output, Shift+U one, C craft at Hub, V cancel batch. Build blocks physical interaction.|
|Safety|2.5 s red outlined commander warning, exit_on_damage off by default. Existing CombatHealthComponent exposes cumulative damage and depletion only. Observe positive increments on Commander/HealthComponent if present, without adding health, enemy targeting or immunity. No such component exists in normal gameplay. No reliable live hit exercise. K11 attaches an isolated component and exercises real take_damage plus an unrelated target. No inference from distant attacks.|

New values are provisional. The camera never supplies a placement grant. Limits do not implement fog, radio or flight policy. No pause on Build. The parent controller historically has separate camera settings, while P5C uses the mode-specific limits and pan speed above.

## Rendered evidence

Batch C48-641fc58d63134ea1bbd7e50164cff70f in E:/GameDev/Industrial-Warfare-P01-Staging and E:/GameDev/Industrial-Warfare-Regression-Evidence. Godot 4.6.2 stable 71f334935, Forward+ D3D12 RTX 2080 Ti, 1920×1080 debug without attached debugger. NativeGodotCollector sequential disposable imports and tests. Verify observed window, natural dual zero exits, matched streams and hashes, empty stderr, diagnostics and expected ordered completion. See verification.txt, frames.txt, evidence.sha256, project lists and retained per-case logs. No manual verification or release equivalence claimed.

- Camera2 12/12. K01–06 movement, follow, mode ownership, held keys, zoom and tether. K07–08 rotated Press corner, rejection and visibility. K09–10 authorization, outage and resume through three paid builds with 12 remaining, 15 accounted. K11–12 isolated damage and teardown.
- CamEdge2 10/10 current radius compatibility, Guard2 8/8 accepted authority safeguards, Pickup1 4/4 historical P4 pickup. Pickup1 uses the shared commander fallback without the new rig. Guard2 covers duplicate insertion, quarantine, stale tokens and custody. No added recursive validation or full status queries in camera code. No complete inventory rerun.
- Context2 supplemental P5C harvest, distant deposit denial, local deposit, crafting, Extractor placement and Shift+U transfer. Observer used the physical walk helper, separate from K01 movement input. Context3 printed completion but failed process module identification. Context4 crashed during import (exit -1073741819) before testing. Cause unknown. Context5 passed with the unchanged Context1 observer and no added targeting delay.
- Retained earlier passes After1, Camera1 and Guard1. CamEdge1 failed after direct camera translation was overwritten by a stale offset. Deriving Build displacement from actual rig position fixed it. Unchanged fixture passed. Context1 missed its Extractor target before that change. Precise cause unproven. Context2 includes diagnostic targeting. Legacy1 collector rejection and Legacy2 repeat are recorded with radius verification. An initial F5 comparison referenced the new batch for an old manifest, then used the verified trial archive. No acceptance credit for repeats or diagnostics.

### Before1 and After2

Same observer SHA-256 2B9C3E366681437FE4B088C98F89ED33AD6AD23FC34F78045BF36634FC37E992 with normal P5C 9.0. The starting runtime uses walk directly and a free camera. The candidate uses movement actions and follow. Pan uses the same actions with each rig's own speed. Repeated zoom calls use one-unit diagnostic steps. Sampled post-draw wall intervals, nearest rank ms, ten Build cycles and three sequential paid belts. Motion inputs are scripted. No latency or speedup inference from a single pair.

|Phase|Before FPS|After FPS|After p95 ms|After worst ms|
|---|---:|---:|---:|---:|
|Idle|117.21|120.07|8.70|24.93|
|Walk|119.95|119.92|8.67|8.82|
|Entry|97.68|99.31|8.73|213.12|
|Pan|119.91|119.93|8.73|8.85|
|Move and rotate|119.92|119.92|8.63|8.90|
|Zoom|119.95|119.93|8.69|9.79|
|Pending|120.12|120.11|8.69|9.93|
|Construction|118.03|118.52|17.70|120.02|
|Repeat|120.19|119.92|8.73|14.65|

Initial Build spikes of 232.58 ms before and 354.01 ms in After1 also remain in evidence. No sustained collapse in these samples. Active draw count stayed near 61.9. Editor comfort, release builds, huge factories and other hardware remain unverified. Plant1, HUD overlap and possible off-platform electrical arcs remain open.

## One developer F5

Import E:/GameDev/Industrial-Warfare-P01-Staging/C48-641fc58d63134ea1bbd7e50164cff70f/Camera-F5/project/project.godot in Godot 4.6.2. SHA-256 of Camera-F5.sha256 A53B4498F663501A8BC779C75320C459A45039F2CEFB3E739530224AB2B96862. Normal P5C selector in disposable project only. 1,319 files. Relative to Coverage-F5 four changed plus five added. Relative to Radius9-F5 five changed plus five added because the shared Hub prefab returned to its historical value and plans apply 9 at runtime. Camera2 matches all inputs with 37 generated UID extras. No observer or injected health in F5.

A. Walk west then back. Assess responsiveness and follow comfort.
B. B enters. Pan with WASD, check stationary commander and electrical display.
C. Hold a diagonal until clamped and try wheel limits. Assess range and comfort.
D. Return near Hub. P for Blueprint if needed. Preview Press 8 across the electrical edge, rotate, check cursor alignment. Select 5 and R three times from zero. Place belts at X −4, −3, −2 all Z 1. E over one then Ctrl+E for the rest.
E. Exit while holding a direction. Release, press again, check immediate movement and recenter. Repeat B and O.
F. Walk and preview during delivery and assembly. Report stalls, blocking issues and tuning preferences. F8 ends. No full line, combat or forced damage required.

Rollback would require authorized reversal of camera commits only, preserving the independent balance and acceptance commits. No subsequent package started.
