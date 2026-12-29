# Conveyor blueprint connectivity | Provisional developer verification

Camera and Player Controls v0.1 acceptance is separate at 0c85c012cf52133e831a36d354034d681cb01290 tree 2b861576a4052e9a74a4019d6234266f18175d0c. [Scope and limitations](CAMERA_CONTROLS_ACCEPTANCE.md). The accepted inventory stays at 161 suites and 1,762 expected sections. No historical records changed.

Runtime f086ddfb692b59f43e6baeb95412ca2d81f043fd tree d26f36be4bf8decf6a3a3b14d27a29ccf429a4e3
Tests 915b92e91168f795e92ff9eb35e42c1edab01d6b tree f60bd69bc2695058a56bd93f4e9c1f92757e4d67

## Scope and evidence

The earlier READINESS.md section C (C48-b5c09f6ff158483ba78a6dcca9043295) identified live-only source selection. The accepted camera baseline still normalized pending snaps to auto, resolved straight open ends only after payment and took a separate idle-only path for live turns. Before2 reproduced two disconnected paid corners in one six-piece route.

- scripts/components/conveyor_plan_links.gd indexes snapped cells and owner tokens in each world. A temporary preview consults adjacent headings. Placement, promotion, retry, insertion and tree exit refresh affected labels within three steps, at most 25 cells. A retired owner cannot erase a successor. The existing global player_built end lookup at insertion remains. There is no new recursive authority search, per-frame graph reconstruction or independent job scheduler.
- scripts/p5a1_plans.gd keeps the normal marker and queue. Each P5C unit belt gets a direction glyph and turn caption. Glyph changes are event driven. The original status refresh cadence remains. Rotation is selected before placement or changed by canceling and replacing.
- scripts/ui/main_ordinary_construction_interaction_c5b_i2b.gd reports placement intent and sends standard P5C unit turns through the existing queue. Shift manual placement, special geometry and explicit in-place operations retain separate paths.
- scripts/ui/main_ordinary_construction_authority_c5b_i2b.gd registers a physical belt after guarded paid insertion and ordinary end connection. Only a newly completed belt and its upstream neighbor can trigger conversion. The existing endpoint finder and connection helper recheck both ends and only convert the source in place. Straight alignment takes precedence. A turn requires a unique outward receiver, no competing side feed and free relevant ends. An amber question mark means keep straight and remove a competing plan or explicitly connect after payment. No inference of a receiver rotation or junction.
- Only physical pieces have cargo. Plans have no stock, power grant or operational endpoint. Retain one active site, one logistics drone and one construction drone. No changes to inventory, production, combat, electrical allocation, camera values, collision resources on disk, project settings or saved game format. Rollback unit is the runtime commit with its dependent test and provisional records, retaining camera acceptance. No rollback performed.

## Rendered checks

Godot 4.6.2 stable 71f334935, Windows Forward+ D3D12, RTX 2080 Ti, Jolt. NativeGodotCollector captured separate isolated imports and rendered tests. Natural console and engine exits 0, window observed, clean stderr, matching stdout and engine log with exact ordered labels and terminal markers, recorded digests rechecked for credited runs. Automated scene execution is separate from genuine editor F5. No full inventory rerun.

|Run|Sections|Evidence|
|---|---:|---|
|Belt2|19|J01–05 direct and mixed completion, paid loss and cleanup. J06–09 rotation, replacement, competition and receiver-first construction. J10–12 custody across a gap, forward delivery and backpressure. J13–17 panned and zoomed placement, OP05, six plans, five joins and settlement. J18–19 normal harvest and Extractor transport.|
|Camera1|12|Accepted controls including isolated warning|
|Overlay4|10|Current OP05 radius 9|
|Guard1|8|Construction identity, custody, retirement, HUD and quarantine|

49 selected sections across four suites. Only tests/belt_checks.gd and tests/belt_checks.tscn contribute one new provisional suite of 19 expected sections. No duplicate credit for compatibility, observer runs or repeated attempts. Registry in tools/industrial_warfare_belt_provisional.csv.

Retain Before1 rejected import identity (module), busy launch guard before After1, and Belt1 failed with exit 2. Belt1 directly removed a paid belt without a destruction receipt. The inherited history assertion fired and replacement was blocked. Belt2 uses actual conveyor health depletion and checks recorded loss, salvage and index cleanup, then tests rotation and replacement on clear ground in a fresh world. No bypass of wreckage or historical assertion changes. Overlay1 failed at op05_radius9.gd line 96, exit 2. Its screenshot shows 3/4 coverage and denial at (3,−1), then the click logged a plan. No final clicked pose was recorded. A different cursor target is possible, cause unresolved. Overlay2 rejected the edge correctly, then its preview missed the intended cell during power recovery (lines 17 and 125, exit 2). Overlay3 failed after the hide toggle at line 102, exit 2. Trace1 inherited the unchanged suite, logging before and after original clicks and targets. All ten section groups passed there, with denial and zero plans at (3,−1), then placement at (3,0). Overlay4 then passed all ten sections in the original uninstrumented scene. Keep this discrepancy open for human observation. After1 was an intermediate rendered run before enlarging arrows.

## Matched frame intervals

Identical opening_probe files in dedicated copies only. Same normal entry and six pieces, four replacements of the first pivot then bulk authorization, with that pivot built last. Before2 needed two existing in-place conversions after payment, outside timing. Candidate required none. Both transport samples start with one injected test ore in the first paid buffer and require arrival on the last belt. J18–19 separately require actual extraction. No injected stock or observer in the F5 entry.

|Phase|Baseline FPS|Candidate FPS|p95 ms before / after|Peak ms before / after|
|---|---:|---:|---:|---:|
|idle|116.72|117.98|8.72 / 8.45|24.89 / 25.04|
|entry|92.29|91.06|8.66 / 8.56|321.10 / 347.79|
|rotate|119.92|120.01|8.75 / 9.79|9.60 / 12.69|
|placing|119.93|120.02|9.06 / 11.29|16.97 / 22.02|
|pending|119.93|120.00|8.69 / 8.43|9.64 / 9.82|
|replace|104.46|106.07|8.74 / 8.52|170.21 / 167.96|
|active|115.26|114.56|23.24 / 23.86|181.94 / 162.39|
|transport|120.49|120.48|9.66 / 9.34|11.17 / 10.23|
|repeat|120.00|120.00|9.94 / 10.18|14.08 / 14.46|

Pending mean draws increased from 123 to 135. Active minimum intervals spanning one second were 83 and 88 respectively. Preview movement and placement p95 increased. Input hashing overlapped part of the final construction sample. Treat small differences as descriptive. Both probe scripts SHA-256 E77F9049A39B699CB29A480F78E1F3F392C7CBE6B78647751E77645146ADE7DA.

One comparison on this machine, with wall intervals between post-draw samples. Entry, replacement and construction include isolated stalls. No sustained collapse in the sampled phases. Scale, other GPUs, release performance and human responsiveness remain unverified. Existing Plant1 and HUD overlap remain open. No new commander health source.

## Genuine F5 A–G

Import E:\GameDev\Industrial-Warfare-P01-Staging\C48-38cab84bc16b4896acbc317faf4a37dc\Belt-F5\project\project.godot and press F5. Normal main_gameplay_p5c entry, Hub radius 9, generation 12, full footprint checks, 15 starting ingots and 120 seconds before hostility. Historical 4.5 and controlled 12 remain separate. No controlled changes or automated input. B opens Build, P selects Blueprint if needed, 5 selects Belt, R rotates 90 degrees. Reselect 5 to reset heading. Use left click without Shift. Coordinates are (X,Z) in the placement readout. East is 270° (three R), south 180° (two R). Each belt costs one ingot with two seconds of work plus separate travel, delivery and return.

1. **A** Place (−4,1), (−3,1), (−2,1) east. Look for three right arrows, no active job or debit.
2. **B** Preview (−2,2) south. Look for From turn. Place it. The previous marker should show →↓ and Turn.
3. **C** Add (−2,3) south and (−1,3) east. Look for ↓→ at (−2,3). All six are pending.
4. **D** Hover (−2,1) and press X. The first turn should drop. Replace it east to restore it. The six plans should still cost nothing until authorization.
5. **E** Ctrl+E authorizes all. B returns to follow. Check two physical bends, five joins and nine remaining ingots after retirement. E targets an individual plan. Use a fresh run if interrupted by enemies.
6. **F** Restart. Walk left to the west lane near (−8.4,3.5), then forward alongside the ore to (−8.4,−2). Hold F for two ore (about six seconds), retrace to the Hub near (−6.6,3.5) and press G. Promptly enter Build and Blueprint. Plan Extractor (1) at (−6.5,1) east, then belts (5) east at (−5,1), (−4,1), (−3,1), (−2,1) and south at (−2,2). Ctrl+E and B. The Extractor costs three ingots and two ore. Five belts cost five ingots. Seven ingots remain. Watch ore turn onto the final belt and stop at its open end. A full line should back up. No receiving factory or defenses required.
7. **G** During these exercises pan with WASD in Build, zoom with the wheel and toggle B. Report cue readability, placement accuracy and responsiveness during construction. If interrupted, report where. Keep unobserved outcomes open.

## Input identity and archive

Belt-F5.sha256 contains 1,322 inputs. SHA-256 1FDC3F775F09AAAD4DB7DF43CE3594E837B175F022E0426D515A3F18C268A17C. project.godot SHA-256 63C5E32211DF9AAB8AE4BF754A6805D4A3EB373E60F6E7D49034E4BB3F4E487F. Camera-F5 manifest A53B4498F663501A8BC779C75320C459A45039F2CEFB3E739530224AB2B96862. Three modified scripts and one new helper plus two new test files only. The F5 copy matched its manifest. Belt2, Camera1, Guard1 and Overlay1–4 added only 39 generated UID sidecars each outside .godot. Trace1 added two diagnostic files and 40 UID sidecars. Before2 against Camera-F5 and After2 against Belt-F5 added only the two observer files, pending image, samples and 38/40 UID sidecars respectively. 387 recorded project and evidence hashes rechecked. The first staging check flagged a trailing blank line in conveyor_plan_links.gd. Publication removes exactly one final LF from that file, verified against Belt2. F5 retains the tested bytes. No executable change or post-formatting rerun.

Under E:\GameDev\Industrial-Warfare-Regression-Evidence\C48-38cab84bc16b4896acbc317faf4a37dc see verification.txt, frames.txt, per-case logs, deltas, projects.sha256 and evidence.sha256 (80FF8478A2C07657F21D0C0EA73EEFA871B57359781BE16855859C616F16BFBB). Matching staging batch contains projects, expected labels, pending.png and samples.csv in the comparison copies. Stop for genuine developer results and explicit approval.
