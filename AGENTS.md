# Industrial Warfare — Engineering Instructions

## 1. Project environment

- Project: Industrial Warfare.
- Repository: ChrisGiggleman/industrial-warfare.
- Engine: Godot 4.6.2 Stable.
- Language: GDScript.
- Renderer: Forward+.
- Physics: Jolt Physics.
- Development environment: Windows, PowerShell and VS Code.

Prefer small, scoped changes. Inspect the actual scenes, scripts,
resources, tests and existing engineering contracts before proposing
implementation. Avoid speculative rewrites, unrelated refactoring
and unnecessary architectural changes.

## 2. Authorization and milestone discipline

Work within the explicitly authorized milestone and scope.

Before implementation, establish:

- Authorized milestone and intended deliverable.
- Approved repository and dedicated workspace.
- Current branch and exact HEAD commit.
- Approved base checkpoint.
- Tracked, staged and relevant untracked working state.
- Files permitted to change.
- Existing contracts that must be preserved.
- Required verification and acceptance criteria.
- Rollback and data preservation requirements.

Begin implementation from a clean tracked and staged state unless
the developer explicitly authorizes a documented exception.

Stop and report unexpected changes, checkpoint mismatches, scope
conflicts or missing evidence that prevents safe completion.

Do not interpret approval of a proposal, inspection, implementation
or verification step as approval of subsequent milestones.

Stop at the authorized approval gate. Do not silently expand scope.

## 3. Accepted checkpoints

Preserve the following historical checkpoint identities.

### Accepted U1A runtime

Commit:
942b0cd65273fb808be6f2d2ac0fc0c286c44a9a

Tree:
27de519f2b24c49df39b3e03bb4638d3b93b38fd

project.godot blob:
38fe5557a3fe88f7c60bb2343386b3509bf057a3

Gameplay entry:
res://scenes/core/main_gameplay_u1a.tscn

Gameplay scene blob:
84d93b74c62d97eb7a43daee1bec872759f82f34

### Accepted U1A documentation and engineering foundation base

Commit:
fb7dca71b552f3929705f38fc534ff5b74f469b7

Tree:
eba5b609d3eca91a0f43ec0ed8d403c011bb0818

The documentation checkpoint contains the accepted runtime plus
documentation and regression manifests. Its different tree identity
is expected.

The documentation checkpoint is the initial engineering foundation
base. The runtime checkpoint remains the accepted U1A gameplay and
regression source.

Future approved commits may advance the development branch.
Preserve these historical identities and explicitly record any
subsequently approved runtime or acceptance checkpoints.

### Protected historical checkpoint

Main and the previous protected feature branch were independently
confirmed at the following checkpoint during U1A acceptance:

4cc18872918f04863f3c951eabb0c46116330fe2

Treat this as a historical reference. Verify current references
separately whenever the authorized task requires current information.

## 4. Repository and worktree protection

Use the explicitly approved dedicated development workspace.

Initial engineering branch:
codex/engineering-foundation

Protected branches:

- main
- feature/e3d5c6f-stage-a-role-contracts

Accepted U1A feature branch:

- feature/universal-timed-construction

Do not modify protected branches or integrate into Main without
explicit developer authorization.

Do not repurpose or modify original development checkouts,
verification worktrees, historical verification worktrees or
preserved evidence directories.

Preserve existing local changes, untracked metadata, branches,
stashes, configuration backups and successful or failed verification
and cleanup evidence.

Do not reset, delete, prune, repair or replace existing worktrees
without explicit authorization.

Do not perform any of the following without explicit authorization
covering that operation:

- Fetch, pull, push or synchronization.
- Checkout, switch, restore, reset or clean.
- Stage, commit, stash, merge or rebase.
- Branch or tag creation, modification or deletion.
- Worktree creation, removal, pruning or repair.
- Pull request creation or publication.
- Cleanup, destructive operations or history rewriting.
- Changes to Git, Godot, Codex or system settings.

Never use destructive commands to conceal unexpected changes or
obtain a clean working state.

## 5. Read-only Git inspection

For read-only repository inspections:

- Use git --no-optional-locks.
- Set GIT_NO_LAZY_FETCH=1 for the inspection process.
- Prevent network access when the inspection is authorized as
  local-only.
- Disable external diff and text conversion where applicable.
- Prevent repository-provided hooks, filesystem monitors, filters
  and external helpers from executing during inspection.
- Inspect relevant attributes before operations that could invoke
  content filters.
- Skip and report an affected inspection if it requires an
  unauthorized helper or write.
- Use hash-object without -w when calculating working-file Git
  object identities.
- Preserve Git indexes, references, objects and configuration.
- Keep inspection safeguards process-local.
- Do not create temporary files, logs or reports during a strictly
  read-only assignment unless expressly authorized.

Use full commit, tree and blob identifiers for formal checkpoint
reconciliation.

Distinguish local branches, cached remote-tracking references,
independently verified remote references, tags and stashes.

Do not infer current remote state from cached references.

Distinguish missing objects, incomplete history and inaccessible
paths from genuine branch divergence. Establish ancestry and
ahead/behind direction using available local Git evidence.

If inspection is blocked, report the limitation and continue with
other authorized read-only checks. Do not request broader access
when the current authorization prohibits escalation.

## 6. Internal Codex references

Account for internal Codex references separately from project
branches, remote-tracking references, tags and stashes.

Internal references may appear under:

refs/codex/turn-diffs/

Their presence and counts may vary between inspection sessions.

When reconciling repository references:

- Report project reference identities and counts.
- Report internal Codex reference counts separately.
- Report unexpected reference changes explicitly.
- Distinguish Git tree objects from commit objects.
- Avoid attributing reference creation or deletion to a particular
  process without sufficient evidence.

Do not delete, prune, rewrite or disable internal Codex references
as part of routine repository reconciliation.

## 7. Accepted U1A gameplay contracts

Preserve the following accepted behavior until an explicitly
approved milestone changes it:

- Storage Direct Build construction duration of 10 seconds.
- Storage Blueprint construction duration of 10 seconds.
- Storage construction requirement of 3 ingots.
- Storage demand of 7.
- Existing Press behavior.
- Starting baseline of 15 ingots.
- One construction authority.
- Two drones.

Preserve established engineering contracts involving:

- Material conservation.
- Reservation and custody.
- Building, site, job and drone identity.
- Construction admission and completion.
- Cancellation and recovery.
- Delivery and material ownership.
- Existing compatibility and regression behavior.

Inspect relevant implementation and tests before changing any
contract. Identify intentional compatibility changes explicitly
and obtain approval before implementation.

Do not implement U1B or future economy, world, menu or operational
power changes without explicit milestone authorization.

## 8. Implementation planning

Before making approved implementation changes, provide a scoped
plan covering:

1. Intended behavior and acceptance criteria.
2. Files expected to change.
3. Existing contracts and compatibility requirements.
4. Implementation approach.
5. Verification matrix.
6. Resource and configuration serialization considerations.
7. Risks and rollback strategy.

Avoid changes unrelated to the authorized objective.

Keep documentation, implementation, tests and verification evidence
distinguishable.

Preserve existing tests and approved manifests. Never weaken
assertions, remove coverage, fabricate results or modify tests
solely to make an implementation pass.

Treat unexpected Godot serialization changes as reviewable changes.
Report them and establish their necessity before including them in
an approved change.

## 9. Metadata and evidence preservation

Preserve existing local-only metadata and historical evidence.

Relevant metadata may include:

- .uid
- .import
- .translation
- .godot import and editor data

Do not blanket-ignore, delete, normalize, regenerate or commit
metadata without an approved metadata policy and explicit scope.

Do not assume that every file with a particular extension is
disposable. Establish its role and repository status first.

Preserve historical project configuration sources and backups.

File counts and extension distributions do not establish
byte-for-byte equality or historical SHA-256 equality.

Do not repeat accepted cleanup procedures or evidence audits
without explicit authorization.

Retain successful and failed evidence directories.

## 10. Accepted regression inventory

The following is the formally accepted U1A developer-local
verification baseline.

| Inventory | Suites | Manifest-expected sections |
|---|---:|---:|
| U1A isolated | 4 | 28 |
| Historical production | 112 | 1475 |
| Historical legacy | 4 | 61 |
| Combined historical | 116 | 1536 |
| Distinct accepted inventory | 120 | 1564 |

Genuine manual F5 gameplay:
6 of 6 accepted scenarios.

The combined historical inventory comprises production and legacy.
The distinct accepted inventory comprises isolated U1A and combined
historical coverage. Do not double-count component inventories.

Section totals are manifest-expected sections. They do not establish
independent assertion counts.

These results are previously accepted developer-local evidence.
Do not represent them as newly executed Codex tests.

Retain documented debugger, warning and verification limitations.

Do not silently change accepted counts, suite selection, execution
order, expected sections or configuration sources.

## 11. Approved regression manifests

Preserve the following approved manifest identities.

### U1A isolated

Manifest:
tools/industrial_warfare_u1a_isolated_accepted.csv

Manifest blob:
051b5a2272701ae2aa280bef8deac82971c3d17f

Configuration source:
942b0cd65273fb808be6f2d2ac0fc0c286c44a9a

project.godot blob:
38fe5557a3fe88f7c60bb2343386b3509bf057a3

### Historical production

Manifest:
tools/industrial_warfare_u1a_historical_production_approved.csv

Manifest blob:
e6d902fb0ee592cd04ff20ea2c56ff2e05cf1cdc

Configuration source:
4cc18872918f04863f3c951eabb0c46116330fe2

project.godot blob:
8cddcd7737b7c7a1240ec6104892ec01c561f700

### Historical legacy

Manifest:
tools/industrial_warfare_u1a_historical_legacy_approved.csv

Manifest blob:
b0be550a111248dcaf1543c577bd0aae63d64d0c

Configuration source:
995bdcaf4116bee654819d50f691da6075de4289

project.godot blob:
448ebf3578229d3d030289f825157060b0128681

All three accepted inventories use the accepted U1A runtime source.

The approved manifests are available at the accepted documentation
checkpoint. Historical configuration sources identify the relevant
project.godot versions.

Preserve original manifest status fields. Historical approval-stage
labels may predate subsequent execution and formal acceptance.

Use the relevant acceptance records to establish accepted outcomes.

## 12. Verification and evidence standards

Distinguish clearly between:

- Static source inspection.
- Git object and checkpoint verification.
- Manifest inventory validation.
- Automated test execution.
- Developer-local F6 verification.
- Genuine manual F5 gameplay verification.
- Formal developer acceptance.

When authorized to execute tests, record relevant evidence:

- Godot executable and version.
- Runtime commit and active configuration.
- Manifest identity and selected suite inventory.
- Execution method and environment.
- Actual logs and observed completion evidence.
- Expected and observed section labels and counts.
- Exit codes, failures, warnings and limitations.
- Skipped, timed-out or indeterminate results.

A successful process exit code alone is insufficient evidence
of a passing suite.

Do not classify missing completion evidence, forced termination,
timeouts or unknown output as passing results.

Do not conceal failures through retries or omit unsuccessful
attempts from the reported evidence.

Preserve genuine manual F5 gameplay verification and its separate
approval requirements.

Do not assume headless execution is equivalent to rendered F6
execution without demonstrated parity.

Do not launch Godot, import resources, execute project scripts,
run builds or repeat regression verification during read-only
inspection assignments.

Regression runner implementation, pilot execution, expanded
execution and adoption require separately approved scope.

Use approved isolated test workspaces for future automation.
Do not repurpose preserved verification worktrees.

## 13. Security, permissions and billing

Use least-privilege access appropriate to the authorized milestone.

- Preserve sandbox protections and on-request approval controls.
- Obtain explicit authorization for writes and necessary escalation.
- Never request unrestricted access for convenience.
- Respect local-only and network-disabled assignments.
- Do not inspect credentials or unrelated personal directories.
- Redact credentials, tokens and sensitive remote URL components.
- Do not expose secrets in reports, commands or generated files.
- Do not install software or dependencies without approval.
- Do not alter unrelated system or application settings.

Stay within existing approved ChatGPT Plus usage and billing
controls.

Do not purchase credits, request paid resets, configure separately
billed API access or change subscriptions or paid services.

Report usage or access limitations without attempting to bypass
them.

## 14. Reporting and Git delivery

Report findings accurately and distinguish:

- VERIFIED
- MATCH
- DISCREPANCY
- UNAVAILABLE
- BLOCKED
- PROPOSED

Use classifications appropriate to the available evidence.

For implementation and verification reports, identify:

- Authorized milestone and scope.
- Starting and resulting checkpoints.
- Files changed and actual behavior affected.
- Configuration and resource serialization changes.
- Tests executed and tests not executed.
- Automated and developer-local evidence separately.
- Existing limitations, unexpected changes and unresolved failures.
- Remaining approval requirements and rollback considerations.

Do not claim acceptance or successful verification without
supporting evidence.

When commits are authorized, use concise commit subjects identifying
the approved milestone and actual change. Include relevant scope,
verification results and known limitations in the commit body when
appropriate.

Keep unrelated changes out of approved commits.

Do not stage, commit, push, open a pull request or merge without
explicit authorization for the relevant operation.

## 15. Instruction scope and approval boundaries

These repository instructions supplement applicable system
instructions, developer instructions, sandbox permissions,
repository protections and explicit task authorization.

They do not independently grant permission to modify files,
execute tests, access networks, change repository references,
perform cleanup or implement future milestones.

Observe applicable instruction precedence and the current
authorized scope. If an unresolved conflict prevents safe
completion, report it before proceeding with affected work.

Preserve the accepted baseline and existing evidence.

Stop when the authorized milestone is complete and report the
result before beginning separately authorized work.
