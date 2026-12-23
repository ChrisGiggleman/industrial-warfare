# P5A operational electricity | rendered verification

Implementation approved against [P5A readiness](P5A_READINESS.md). Base `66b1b9f5d4ee3fea8561198c2857ebdae1a0b0e4`. See [formal acceptance and developer F5 results](P5A_ACCEPTANCE.md). [Accepted P4](P4_ACCEPTANCE.md) retains 137 distinct suites and 1,651 expected sections.

## Runtime

Use `res://scenes/core/main_gameplay_p5a.tscn` in a disposable project. The tracked entry stays U1B. The scene inherits P4 and adds a status label and industry controller. Construction runs first, HubCraft at physics priority 10 and Industry at 20. The existing allocator retains construction's 12/5 spare assertions. It holds a released construction grant and the actual attended craft charge through the terminal tick. The separate read-only budget identifies the world, Hub source, physics frame and winning component IDs. The accepted world permits one source and no edges. The network fixture tests islands independently.

Only committed, intact, covered machines with the actual ports, resources, inputs and space can work. Each receives two units or waits. Contested service rotates after one powered second. A power pause retains elapsed work. The existing extraction and recipe transactions run with synchronous grant and inventory checks. Belts, manual gathering, pickup and deposits remain free. No additional generator, charging, scheduling service, defense, recipe, material price, save format, resource schema or historical manifest changes.

## Rendered checks

Godot 4.6.2 stable 71f334935, Windows D3D12 Forward+, C4.8 batch `C48-9fd327ae2ca249db969ad5381545fbc6`. Each attempt used an isolated project and the pinned collector. Check the external staging tree for configuration and expected output, and the regression evidence tree for original observer journals, logs and stream hashes. A run requires the ordered markers, terminal output, clean matching streams, rendered window, verified exits and hashes. Counts refer to labeled sections, not independent assertions or additions to the accepted inventory.

| P5A evidence | Sections | Checks |
|---|---:|---|
| Grid01 | 2 | Whole footprint, two islands, explicit disconnection and restoration, rotation at three step sizes |
| Power03 | 4 | Power-only pauses near completion, stale invocation, natural blockage and restart, ore → ingots → ammunition, one unused unit, three contenders under protected loads |
| Edge01 | 4 | Terminal craft and build, 30 and 120 FPS caps, repeated outages and one remaining finite ore |
| Budget02 | 3 | Unpowered supply, mine during construction, two fed mills, exact fit, total interruption, free belt and conservation |
| NextJ04, NextK03retry, NextN02retry | 14 | Reverse modes and combat salvage, staged cancellation and returns, duplicate and competing pickup |
| NextW03, NextS01retry | 13 | Three Press builds, zero-stock recovery, physical expansion, saturation, restart, protected full Hub |
| Total | 40 | Nine successor scenes |

Power03 and Budget02 move earned stock between real inventories using test-only transfers to keep competitors fed. These transfers add no player interaction. The factory run uses the actual belt and commander. At expansion it recorded 89 stored ore, 41 raw in the line, 19 finished ingots, four collected ingots, two collected raw and seven remaining starter ingots. The accounting is 41 + 2 × (19 + 4) + 2 = 89. Automation controls the enemy. Frame caps do not establish measured rendering performance.

### Compatibility

| Evidence | Suites | Sections |
|---|---:|---:|
| CompatJ04, L08, K03retry, W03, N02retry, S01retry (all Compat prefix) | 6 | 30 |
| CompatP2A, CompatH01, CompatR02retry, CompatM03, CompatD02, CompatZ02 | 6 | 39 |
| CompatUB1, Recovery04, FocusUB3, FocusUD4, FocusUD5 | 5 | 18 |
| RetryUP03, FocusUP04, FocusVP05retry, FocusVP06 | 4 | 28 |
| CompatFinite, CompatPorts, CompatRecipe, CompatMake, CompatLink | 7 | 59 |
| Compattimed, Compatworldretry, FocusUP02, FocusCustodyB | 6 | 84 |
| Total | 34 | 258 |

CompatFinite and FocusCustodyB each host three original scenes. RetryUP03 and FocusVP06 used separately recorded supervised normal closure after transcript review. Their controlled-close records supersede the observer's Natural field. Generated IDs vary. No full historical rerun or strict historical byte equality is claimed.

### Uncredited attempts

- Power01 stopped at startup because the inherited production interaction guard excluded P5A. Added the exact successor. Power02 expected demand from a full mine. The corrected fixture checks zero demand and feeds the mill before expecting recovery.
- Budget01 checked six free units as the craft batch cleared. The final charge remains held. Budget02 checks accounting at completion and the following tick.
- CompatUP03 timed out clearing empty wreckage. An initial log hash read hit file sharing restrictions. Shared reads verified the idle failed window before supervised normal closure. The unchanged retry passed.
- CompatUB2 failed authorization. RetryUB2 observed a different preview location. FocusUB2 denied active cancellation and completed the build. Recovery04 passed unchanged, including all seven returns. Desktop pointer sensitivity remains a risk. No single cause established.

## Original developer F5 procedure

Use the prepared P5A copy (`P5A-F5/project/project.godot` under the staging batch) in Project Manager only after the separate F5 decision. Confirm P5A as entry and use the controls, coordinates, bills and three fresh starts from [P4 genuine F5](P4_GENUINE_F5.md). Apply the following changes to those checks.

1. Check 12 free at landing. Build the mine, mill and belt. Ready pair draws four, moving belt zero. Verify physical reinvestment and that the unfed expansion mill requests zero. Collect from saturated buffers to restart.
2. Repeat cancellation and generator interruptions. Check frozen machine progress, no output bursts and readable local reasons. Expect seven for building, one for an attended batch and two per ready machine. Verify the grid display stays legible under live pressure. Use a fed Press where feasible. Automated competition uses independent physical supplies.
3. Repeat the three paid Press builds, harvest eight, craft three times and fund the mine from zero. Confirm stored output while the Hub remains empty. Record any enemy interference, debugger diagnostics or unexpected balances separately.

Preserve unsuccessful evidence. If incompatible, stop the successor and use a separate copy of accepted P4 runtime `6182c87577870c85bb9db273c61fe9d02719e6aa` with its P4 entry. No migration is needed. Do not reset the development worktree.
