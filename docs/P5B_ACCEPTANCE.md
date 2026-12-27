# P5B formal acceptance — Regional Ammunition Distribution and Ammo Silos

The developer accepted P5B following controlled F5 verification and reconciliation. Preserve [P5A.1](P5A1_ACCEPTANCE.md), the [provisional verification record](P5B_VERIFICATION.md), its manifest, the [F5 procedure](P5B_F5.md) and all raw evidence.

| Checkpoint | Commit | Tree |
|---|---|---|
| Accepted runtime | 298e574c197d7100914b2c9c0f25a3b19c84a4bd | bb4fd5b047bb56b82ad9e6a0311823d7de48702f |
| Provisional records | 916d2307926345970d2b96ff8dcaee671efa4f90 | 36b31e0f57c68cb13f48dd158949086f3cefd468 |

The records commit changed three documents and a manifest only. Acceptance changes records only. Prototype values remain subject to balancing. Preserve the empty 16-round, three-ingot, ten-powered-second Silo, independent radius six, passive operation, physical belts, backpressure, separate overlapping stocks, distance then placement order, live fallback, single-use atomic transfer, stale/replay denial, guarded salvage and existing Hub behavior. The J receiver remains controlled-only.

## Developer-reported controlled F5 results

18/18 passed in P5B-F5/project, batch C48-73335dea0c344f16800632c887a003b4. Hostiles were suppressed and electrical radius expanded to 12. No other observations were provided. Debugger cleanliness, unreported usability issues and hostile performance remain unverified by this report.

- A1–A3. Placed and authorized a Silo, cancelled powered work and recovered four ore and 15 ingots.
- B1–B5. Placed ten factory blueprints, operated the Extractor–Smelter line, collected and deposited eight manufactured ingots, completed the remaining queue through bulk authorization and finished with zero Hub ore and ingots.
- C1–C6. Delivered ingots, manufactured rounds and delivered them by belt. A filled to 16, B remained empty, excess waited without loss and Silos drew zero.
- D1–D4. Outage paused manufacturing and preserved stock. An out-of-range request gained nothing. The request near empty B gained one round from A. Restoring power replenished supply.

## Reconciliation

Rechecked all 1,296 inputs against Factory1, the candidate paths against applicable staged sources, and the retained import and test journals, process/window observations, clean exits, stream hashes, matching logs, ordered sections and terminal markers. No new execution claimed. Normal2, Layout1, Silo3 and Factory1 contributed 1 + 1 + 3 + 8 = 13 verified sections. Factory1 reconciled ten manufactured ingot inputs to 40 rounds at saturation, 16 + 16 in Silos, one on the belt and seven upstream. After another batch, four went to salvage within the 44-round balance.

The [accepted manifest](../tools/industrial_warfare_p5b_isolated_accepted.csv) adds four unique scenes to 149 suites / 1,701 sections. The reconciled inventory is **153 distinct suites / 1,714 expected sections**. Exclude Edge1, Queue1 and Zero1 (4 + 5 + 4 focused passes), earlier Build2, failed attempts and developer entries.

## Seven retained unsuccessful attempts

Base01 had conflicting inherited test constants and rejected module identity. Base02, Build1, Normal1, Silo1 and Silo2 lacked verified module identity. Plant1 reported plan #7 occupying the belt target (3, 1) after the first line was funded. Layout1 and Factory1 checked adjacency and placement before funding. The developer also placed all ten plans. These sequences do not reproduce the exact failed state. The single rejection establishes neither a reproducible blocker to the approved workflow nor a custody failure. It remains unexplained and open. If repeated, capture the build order, plan rectangles, snapped pose, camera and pointer, hit target and active site before retrying. Retain earlier pointer and hostile pacing observations.
