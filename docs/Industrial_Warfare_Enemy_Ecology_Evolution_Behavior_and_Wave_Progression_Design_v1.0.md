# Industrial Warfare — Enemy Ecology, Evolution, Behavior and Wave Progression Design v1.0

**Design owner:** Chris Giggleman  
**Date:** 1 January 2027  
**Status:** Approved enemy-system design consolidation; documentation only, not implemented or engineering-accepted.  
**Companion:** Industrial_Warfare_Game_Design_Master_v0.9.md

## Authority and limits
This consolidates the final confirmed Enemy Ecology architecture, EN37 C, EN115A/EN115B, EN116A/EN116B, and the final developer clarifications. The historical design conversation selected EN01–EN116; their complete individual option wording is **not contained in the repository** and must not be reverse-engineered or fabricated from this summary. Preserve all prior approved design decisions and refinements wherever their authoritative text is available. This document is a system-level governing specification; it is **not** a reconstructed one-to-one ledger of 116 decisions. No code, balance values, runtime acceptance, test records or protected branches are changed.

## 1. Enemy ecology and planetary resistance
Enemies form an evolving planetary ecology rather than only scripted waves. Planetary origin and classification, regional populations, territorial control, expansion, movement, intelligence, adaptation, industrial attraction, elite enemies, bosses and planetary claiming interact. Difficulty, planetary environment and player activity affect encounter pressure. Pollution is an industrial-attraction and attack-pressure signal, not a player environmental-exposure damage system. The exact enemy roster, numbers, formulas and planet-specific modifiers remain subject to their existing approved specifications and later balance work.

## 2. EN37 C — Hybrid organized wave generation
The wave director considers an underlying attack cadence, planetary difficulty, available regional populations, off-map planetary reinforcements, enemy evolution, industrial attraction, territorial aggression and progressive intelligence. Attack compositions vary. Protected recovery opportunities are part of the design. Ordinary waves do not expose an exact countdown. Do not assume every wave requires a local population to spawn or that attacks follow a fixed visible timer.

## 3. Elite enemies, bosses and planetary victory
Elite enemies and planetary bosses may supply unique specimens, research discoveries, blueprint opportunities or salvage under existing physical-recovery and research rules. The final planetary assault is the official campaign completion boundary once successfully defeated. The end of the assault, not a later voluntary departure, determines campaign results. The player may remain on the planet afterward.

## 4. EN115A/EN115B — Research eligibility at victory
At the instant of successful final-assault completion, record a durable eligibility snapshot:
- Research completed before or during the assault is pre-victory.
- Any research project genuinely **started** before the cutoff may finish afterward and remain eligible for permanent progression. Merely queued, selected or available research does not count.
- A specific specimen, blueprint, component or technology discovery legitimately obtained before the cutoff retains pre-victory discovery eligibility. Subsequent analysis of **that specific obtained discovery** may remain eligible even if its analysis begins after victory (developer's option C).
- Boss rewards physically obtained during the final assault are pre-victory, subject to the ordinary recovery, transport, archive and research requirements.
- Newly obtained discoveries, ordinary newly started research, and newly generated Research Points after victory are post-victory and cannot generate additional campaign unlocks.
- Do not convert the entire visible research tree into eligible discoveries. Do not permit post-victory discovery farming.
- Finishing eligible analysis is not an exemption from material conservation, research prerequisites, delivery or corporate archival requirements.

For mixed work, eligibility follows the provenance of the specifically obtained discovery or the genuine pre-cutoff start of an ordinary project. The design must preserve the distinction between an eligible **discovery record** and an unlocked, purchased, activated or manufactured technology.

## 5. EN116A — Frozen expedition records
Immediately on final victory, freeze the official expedition duration, extraction, manufacturing, ammunition production and expenditure, enemy eliminations, construction and destruction, research accomplishments, electrical generation records, drone activity, corporate score, achievement progress and eligible leaderboard results. No new official historical expedition statistics are recorded afterward, including for later eligible analysis. Live operational telemetry may continue for factory management, but cannot change the frozen official results. There is no separate post-victory performance record.

## 6. EN116B — Peaceful post-victory continuation
Disable all enemy spawning, reproduction, organized attacks, territorial expansion and new bosses; resolve remaining retreating populations. Manufacturing, power, extraction, construction, reconstruction, recycling, drone logistics, local research, saving and resuming remain available under existing finite-resource constraints. New post-victory discoveries and ordinary research stay local. A permanent player-controlled **End Planetary Operation** action is available; departure is optional. No additional campaign score, achievements or leaderboard progress accrue after victory.

## 7. Completion state transition
```mermaid
flowchart TD
    A[Active planetary expedition] --> B[Final planetary assault]
    B --> C{Assault defeated?}
    C -->|No| D[Continue active expedition or failure rules]
    C -->|Yes| E[Snapshot eligible discoveries and started research]
    E --> F[Freeze official expedition records]
    F --> G[Peaceful continuation: no enemy activity]
    G --> H{Player ends operation?}
    H -->|No| I[Factory and local research continue]
    I --> G
    H -->|Yes| J[Depart planet and apply eligible corporate progression]
```

## 8. Orbital ship rewards — proposed separate progression design
**Not approved as an implemented or finalized economy.** Developer suggested that final-boss rewards could unlock blueprints or research purchasable at the main orbital ship using coins or campaign-completion rewards. Proposed model: boss discovery establishes eligibility; orbital-ship authorization purchases a license using campaign-earned credits; valid prerequisites and archive rules still apply. Credit names, amounts, sources, shop catalog, pricing, whether licenses are required for all rewards, and reward balancing remain open. Do not treat this proposal as a confirmed RT01–RT80 change or automatically grant purchases.

## 9. Preservation and implementation boundary
This document supersedes conflicting **enemy design proposals** only where the above final developer clarifications are explicit. Preserve research v1.0, defense v1.0, power v1.0, industrial production v1.0, drone/Hub architecture, previous Master v0.8, engineering records and tests. Implementation, test acceptance, balancing and Git merges require separate authorization.
