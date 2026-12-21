# P2A | Carry common ore to the Hub

**Historical proposal.** [Opening Economy v0.2](Industrial_Warfare_Opening_Economy_v0.2.md) governs the implemented slice, consistent with [Master Game Design v0.3](Industrial_Warfare_Game_Design_Master_v0.3.md). The developer accepted U1B and P1. [Current verification and F5 checklist](P2A_VERIFICATION.md).

The four-ore limit, fifth-ore denial and whole-stack rejection below are superseded. Hold to repeat every three uninterrupted simulation seconds, up to eight. With only three usable spaces, depositing four moves three and leaves one carried. Retain the physical, custody, isolation and historical checks.

## Original proposal

**Proposed after formal U1B acceptance.** A player can gather ore, walk it back and deliberately transfer it into the existing Hub. Carried ore cannot fund construction. This slice proves replenishment of raw stock only.

## Decisions needed for this slice

1. Approve one fixed successor landing with the existing Hub, 15 ingots, zero ore, capacity 40 and one nearby infinite common ore node. Leave landing selection and difficulty tuning for later.
2. Approve a minimal movable player with proximity interactions and one bounded ore stack. Permit hand delivery of raw ore into the construction Hub, with whole-stack rejection when it cannot fit.

These are proposed defaults. After the F5 decision, explicit implementation authorization can adopt both together. No recipe, relay, mixed bill, combat or campaign choice is needed here.

## Proposed implementation boundary

- Add an opt-in successor scene such as `scenes/core/main_gameplay_p2a.tscn` inheriting U1B, with its own launch configuration in disposable verification copies. Keep existing defaults, scene identities and historical configuration sources intact. Bind the successor explicitly to the single construction authority. Disable the new path everywhere else.
- Keep Hub X/Z at (−4.5, 3.5). Try the deposit at (−6, −2) with an Extractor candidate at (−6.5, 1). Verify walkable access to both interaction points, collision clearance and a legal covered machine footprint. Harvesting needs player proximity, independent of construction coverage. Reuse ResourceNodeRuntime and a successor-only infinite definition. Never edit the finite source.
- Use a visible player body, separate movement and contextual actions that leave building and camera controls intact. Prototype one stack of four, one ore per completed hold, slower than automated extraction. Show carried count, Hub count and rejection reason. Cancel on release, loss of range or invalid target. Walking past the Hub does nothing.
- Route extraction and explicit deposit through an authorized inventory operation. Validate player, source, destination, item, quantity, proximity, current revisions and capacity including reserved returns. Commit the carried debit, Hub credit and expected ledger revision together before notifying listeners. Preserve ingot checks and outstanding claims. Reject stale, duplicate or reentrant requests without mutation. Retrying a rejected action requires fresh validation. No second ledger, automatic refill or general factory ingress.
- Each completed harvest increases issued ore and carried stock by the same amount. For this route, issued ore equals carried ore plus net authorized receipts. Each deposit conserves their combined quantity. Block unrelated writes, including equal-total substitutions. No ore spending, crafting, drones for general freight, mixed timers or new power rules.

## Evidence required before acceptance

1. **Isolated successor** — Start at zero ore. Harvest four, reject a fifth, walk back and deposit once. Expect four Hub ore, zero carried, unchanged 15 ingots. Repeat a new cycle. Reject remote input, interrupted holds, invalid items, stale revisions and replayed completions. With three free spaces reject four intact, then free space and retry. Exercise a pending construction return and an unauthorized inventory change.
2. **Focused compatibility** — Run the five provisional U1B scenes separately. Use the [published matrix](U1B_FOCUSED_COMPATIBILITY.md) for U1A P03–P06, production P02/P08/P09 and legacy P10. Expand for other touched shared paths. Keep each original configuration and manifest distinct. Confirm finite nodes, starter stock, claims, cancellation and return, and unchanged historical input behavior.
3. **Gameplay** — In an isolated rendered successor, demonstrate the walk, reach limits, deposit feedback and valid machine preview. Record genuine developer F5 separately. Retain failed attempts and diagnostics. No result is claimed here.

Use disposable copies, the supervised collector within its validated limits and pre/post integrity checks. Stop on unexplained differences. Roll back by selecting the preserved U1B entry in a fresh copy. Do not migrate saves or rewrite earlier evidence.
