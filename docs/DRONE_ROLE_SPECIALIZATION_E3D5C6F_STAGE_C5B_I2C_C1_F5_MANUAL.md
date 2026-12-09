# I2C-C1 — Genuine F5 manual verification navigator

Date: 2026-12-09. Accepted candidate `6bda000728503ba4f6c8f96b375c3f4159d65f02`. Developer-local isolated A–L 12/12 accepted. Manual gate OPEN 0/12. Distinct automated inventory 115 suites /1529 expected sections; manual evidence not additive. Normal F5 only on feature branch; no PR or merge.

## Setup and controls

Clean local verification checkout at accepted candidate or documentation-only descendant; confirm project.godot run/main_scene=res://scenes/core/main_gameplay_c5b_i2c_c.tscn. Stop F6, reload project if prompted, run F5 with game window focused. Maximize if HUD obscured. W/A/S/D camera, wheel zoom, B placement, P blueprint toggle while placing, 8 Press, R rotate, left click placement/select, E authorize hovered site, Ctrl+E authorize, X cancel hovered site, RMB exit placement, Delete in placement mode toggles demolition, then click intended player-built target; RMB exits. Generator HUD button toggles actual generator. 1 Extractor, 3 Storage, 4 Smelter, 5 Belt. No editor/Remote Inspector changes, direct test helpers, injected stock, synthetic timing or enemy disabling. Read-only observation permitted. Restart normal F5 between independent scenarios when needed; keep M11 three commits in same world. Log unexpected quarantine/errors and exact HUD phase; do not pass a blocked or unobserved subtrial.

Initial Hub position (-4.5,0,3.5), coverage radius 4.5, generation 12, Hub 15/40 ingots, bill 5, work demand 7, duration 18 seconds powered. Example covered Press centers from isolated fixture: (-4.5,0,0.5), (-1.5,0,3.5), (-4.5,0,6.5), approximately three tiles north/east/south of Hub. Use normal mouse and camera rather than setting positions. Uncovered test near (-6.5,0,0.5) was denied by accepted F6 geometry; choose clear outside-coverage location and confirm actual denial (no claim). Use a clear fourth location such as (-7.5,0,3.5) after three commits. Exact placement may differ with live gameplay; do not force through collision. HUD account = stock + cargo + stage + sealed + committed; reserved is a subset of stock. Expected 15 throughout ordinary construction; normal manufacturing inventories are separate.

## Scenarios

M01 — Startup: F5 normal launch; camera moves/zooms, Hub, labeled drones, live moving zombie/target, build HUD and construction HUD. Initial stock 15, reserved/cargo/stage/sealed/committed 0, grant 0/7, accounted 15, ready without quarantine. Inspect game output for errors.

M02 — Preview: B, 8 in normal placement, try clear ground (instant Press denied); P, move pointer and R rotate; invalid Hub overlap denied, valid clear footprint planned only on click; RMB removes preview. Reenter placement to cancel any plan, stock untouched. Blueprint cannot become operating Press without work.

M03 — Authorization: use fresh F5 if needed. Place clear uncovered plan, E or Ctrl+E, observe denial without reservation/flight, X cancel. Covered plan, hover and E; duplicate E/Ctrl+E and second plan denied while original site active. In another trial authorize via Ctrl+E. Observe stable mission ID, one site, no double reservation. Continue M04–06 where practical.

M04 — Logistics: watch actual worker travel to dock, claim then physical pickup (Hub 15 to 10, cargo 5), delivery (stage 5), empty logistics drone home and escrow sealed 5; no work before legitimate handoff. Observe HUD and visible motion, use fresh trial if transient stage missed; no artificial pause/step.

M05 — Construction: builder departs and arrives, grant 7/7 while working, work rises to 18 seconds of powered time, no premature operational building. Verify actual progress and continued accounted 15. Finish M06 or restart as needed.

M06 — Completion: confirm Press appears once, site disappears, committed 5/stock 10, no reserve/cargo/stage/sealed after retirement, grant 0; both roles return home. Connect physical belts and feed Press via ordinary extractor near ore deposit -> ore belt -> Smelter -> ingot belt -> Press -> output belt/Storage, rotating/connecting ports through normal placement. Observe real input/output/round cargo and connection status (select building or belt). Can prepare feeder first in fresh session if necessary. Live enemy may interrupt factory; do not inject items or disable enemy. If unable to observe functioning production under ordinary gameplay report blocked and exact reason, not pass.

M07 — Early cancellation: fresh game or uncommitted budget, repeat separately for planned (before E), reserved/unpicked outbound, and loaded cargo. Hover site X at target phase. Verify real return of any loaded cargo, cleared site, claim, no commit, both drones home, Hub restored to starting uncommitted stock (15 if no prior commitments), accounted 15. Try fresh successor. Repeat if transient phase missed.

M08 — Later cancellation: separate trials at stage 5, sealed 5, active work before terminal; X on site. Observe return of original materials, no operating Press or committed increase for cancelled mission, no premature reseed, all custody clear and both roles home. Verify next plan admitted. Retain existing commitment if testing after previous success.

M09 — Power: authorize and wait for active work with elapsed >0; generator OFF, grant 0, builder parks, clock frozen, stock/custody conserved. ON restores grant 7 and original mission/elapsed, finishes once. Separate fresh trial OFF while working, wait parked then X, restore generator if recovery waits for power; verify physical return and no commit from cancelled mission. No fabricated power.

M10 — Combat: allow actual live zombie to attack a completed Press (no forced positioning/damage). Observe health loss and destruction, destroyed count +1, commitment not refunded, salvage consistent with real cargo present; successor permitted if funds remain. If postcommit-before-retirement loss happens, note it; do not claim unobserved race. If enemy targets other structures or cannot destroy Press naturally, report exact observed behavior. No forced damage.

M11 — Demolition and exhaustion: one fresh session, complete three sequential Press missions, same Hub 15->10->5->0, cumulative committed 0->5->10->15, distinct mission IDs, conserved account. Fourth clear covered plan authorization denied for insufficient stock; cancel it. In this session or a separate session for demolition as needed, B then Delete then left-click an intact committed Press, exit RMB; verify removal, destroyed count +1, no construction refund, legitimate salvage if cargo existed, surviving operational Press(es) and successor as funds allow. Record whether enemies naturally destroyed any Press (live counts can differ from cumulative commitments). No requirement to keep all three intact against live combat.

M12 — Existing gameplay: normal (P off) Storage/Extractor/Smelter/belts placement and selection, camera and HUD, physical production and transport, legacy combat/destruction; check no unexpected quarantine, duplicate authority or ordinary non-Press material debit. Use actual controls and record any obstruction/overlapping HUD. No forced setup.

## Reporting

Mark each M01–M12 only after all required subtrials observed; note fresh sessions, actual HUD values, losses, warnings, errors and unobserved optional race. Full manual acceptance requires developer report 12/12 and evidence at accepted C1 candidate. No final regression run or manifest yet. Approved matrix: production 111/1468 plus legacy 4/61 at identical C1 source commit, separate disposable worktree original project.godot only; final manifest separately approved. No PR or merge.
