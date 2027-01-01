# Defensive Construction v0.1 acceptance

Accepted on feature/u1b-universal-timed-construction from launcher d35bcd45fbaee4bf284c20e0814bb80a01eff56b.
Gameplay d897d4f0e006f7a903ed7815b092054adf1bb2f1, tree 2e6dcb863fb10141274b15f6074ea61413e0c33f. The fortified_candidate scene adds walls, personnel gates, cardinal planning, guarded delivery and recovery, local gate power, hostile routing and passable breaches. The expedition default and historical configurations remain intact.

## Genuine developer F5

Test A — Individual wall placement and automatic connections: PASS
Test B — Continuous drag placement: PASS
Test C — Drone delivery and timed defensive construction: PASS
Test D — Automatic, locked and manual gate operation: PASS
Test E — Commander collision and drone overflight: PASS
Test F — Enemy obstruction and route selection: PASS
Test G — Wall damage, destruction and breaches: PASS
Test H — Integrated fortified factory and turret defense: PASS

Gameplay feedback:

- Placement: Easy and intuitive
- Gates: Easy to use
- Cost: About right
- Speed: About right
- Strength: About right
- Performance: Smooth
- Stuttering: None noticed
- Enjoyment: Yes

All eight scenarios passed.

## Accepted prototype tuning

- Wall footprint: 1×1.
- Wall cost: one iron ingot.
- Wall construction: two powered seconds.
- Wall health: 40.
- Wall operational electricity: zero.
- Personnel gate footprint: 1×1.
- Gate cost: two iron ingots.
- Gate construction: five powered seconds.
- Gate health: 60.
- Gate moving electricity: one unit.
- Gate idle electricity: zero.
- Powered movement: 0.75 seconds.
- Manual movement: three seconds.
- Automatic detection distance: 1.65 world units.

These remain accepted prototype values, not permanent final balance.

## Engineering verification

Evidence E:\GameDev\Industrial-Warfare-Regression-Evidence\C48-0afb211c76cd417f9591ea620e24ca45. SHA-256 index 4EF4E5D5E3FE7A7FF1F32A98E95DAEC077E078EA2762CA3D6462F0F989D8097D.
Reconciled 146 indexed files, 1,380 disposable project inputs and 22 source changes. F5 selects fortified_candidate.tscn. Rendered Godot 4.6.2 D3D12 Forward+ with natural dual zero exits and matching markers and logs. Clear perimeter 18/18, fortified factory 1/1. The latter produced 124 rounds, one activation, three shots and one kill, with 16 and 4 rounds replenished. Standard and Normal compatibility 60/60 with no additional credit. Only the two new scenes advance 177 / 1,896 to 179 / 1,915.

Failed imports, job duration, placement, cursor, freed reference, occupancy timing and collision attempts retained. Corrected gate duration and preview contact, and removed empty barrier salvage obstruction without erasing custody. Single attacker, bounded navigation and no durable persistence. Measured ordinary and defensive powered frame maxima of 178.924 and 183.441 ms remain a concern despite positive developer feedback. No claim of a full inventory rerun. The previous launcher remains available for compatibility.
