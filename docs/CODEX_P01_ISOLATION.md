# P01 isolation and observer contract

This is a provisioning checklist and event contract. It grants no execution,
account, access-control, import, evidence archival or process-control authority.
See CODEX_GODOT_REGRESSION_RUNNER.md for the full offline bundle contract.

## Accepted C4.8 native policy

For the accepted trusted pilot only, the developer approved the current
non-admin Windows identity and child-process APPDATA, LOCALAPPDATA, TEMP
and TMP overrides in fresh disposable trees. This superseded the dedicated
account and enforced profile separation requirements below for C4.8.
The original staging sources stayed pristine. Path and hash checks detect
mistakes but do not revoke the user's access rights. No VM, ACL or global
settings changes were required. All live runs used explicit project and
log paths. Scene tests used explicit rendered scene selection.

A verified normal window close after complete, quiet output was permitted.
The five supervised closures require the separate close records described
in CODEX_GODOT_REGRESSION_RUNNER.md. Do not treat the passive reducer's
REVIEW state, a zero exit or the uncorrected Natural field as success.
The original checklist and event contract below remain historical context.
This amendment grants no future execution permission.

## Verified input identities

| Input | Required identity |
|---|---|
| Engineering base | 5922e8e71922a777cd172604cbae30c721d993d1 |
| Runtime | 942b0cd65273fb808be6f2d2ac0fc0c286c44a9a |
| Runtime tree | 27de519f2b24c49df39b3e03bb4638d3b93b38fd |
| Original project.godot | 38fe5557a3fe88f7c60bb2343386b3509bf057a3 |
| Production source | 4cc18872918f04863f3c951eabb0c46116330fe2 |
| Production project.godot | 8cddcd7737b7c7a1240ec6104892ec01c561f700 |
| Production manifest | e6d902fb0ee592cd04ff20ea2c56ff2e05cf1cdc |
| tests/inventory_trasnfer_test.tscn | 39c5327133fd40a456ab45ac3807983f64ecf0cd |
| scripts/components/test_inventory_transfer.gd | 93697224446a763a28a85c3e8fd557060a376372 |

## Historical C4.7 provisioning checklist

The dedicated account and enforced access requirements below were
superseded for the accepted C4.8 pilot. The input pins above still apply.

1. Record the approved standard Windows account SID, profile, execution
   directory and separate evidence root. Reject the developer identity,
   shared profile, reused destination, elevation, links and network paths.
   Confirm effective access under the isolated identity. Require no write
   access to developer data, Git administration, old checkouts or backups.
   Stop on uncertain permissions. Never change global settings.
2. Materialize Git blob bytes into a fresh standalone tree. Inventory all
   1,077 regular files (23,757,776 bytes before substitution), including
   117 tracked .uid files and icon.svg.import. Compare every path and Git
   blob to the runtime tree. Require no .git, shared objects, .godot cache,
   alternate data, hard links, reparse points or unexpected files. Replace
   only project.godot in the new execution copy with the production blob.
   Reconcile all paths again. Require main_gameplay_c5b_i2c_c.tscn.
3. Under the isolated profile use Industrial-Warfare-P01/project, fresh
   attempt-local TEMP and TMP, separate profile app data and a local
   import cache. Verify actual user and log paths. Record ACLs and preflight
   inventory, including metadata. Verify available space and exclusive use.
   Never open a staging copy. A first import needs its own approval.
4. Reserve a new capture- plus 32 lowercase hex identifier. Separate the
   raw producer directory, observer journal, hash inventory and derived
   analysis. Use create-new files and restrictive permissions. No existing
   evidence or handoff directory is an execution destination. The C4.6
   archive allowlist stays empty.

## C4.7 passive observer interface

This event schema belongs to the passive reducer. The C4.8 live collector
records its own journal. The [accepted pilot report](CODEX_GODOT_REGRESSION_RUNNER.md#accepted-c48-results)
explains how those records were reconciled.

tools/regression/P01LifecycleObserver.psm1 exposes Get-P01LifecycleState.
It consumes the full ordered prefix of one attempt as Events (hashtables),
RunId and ElapsedMs (Int64). It does no process discovery, attachment, file
I/O or launching. A future collector must independently attest provenance.
It must retain original records even when the reducer throws. Never omit a
bad row or retry to obtain a different result.

All events include RunId, Kind and nonnegative monotonic AtMs (Int32 or
Int64) relative to the instant immediately before launch. Process events
also require Role (Console or Engine), Pid (positive Int32) and
CreationFileTimeUtc (positive Int64 from the retained Windows handle).

| Kind | Additional fields and producer obligation |
|---|---|
| Start | SHA256 uppercase, checked against C4.3 pins. Engine also needs ParentPid (Int32). Verify the actual console parent handle, creation time and session before recording. |
| Window | Hwnd (nonzero Int64). Verify native ownership against the live engine identity before recording. |
| Exit | ExitCode (Int32) from that exact handle. Record each exit independently. |
| Closed | Stream (stdout, stderr or engine). Require EOF and flushed, closed sinks. Engine log closure follows engine exit and exclusive access verification. |
| Fault | Retain reason and original diagnostic in journal. Mandatory on observation gaps, lost events, unexpected descendants, forced closure, evidence errors or isolation violations. |

## P01 lifecycle requirements

The C4.8 collector checked the pinned executables, process and window
identities, session and timing. It drained redirected streams concurrently
and retained the engine log separately. Polling alone cannot establish
the history of every short-lived descendant.

Production wave 2 order 9 uses res://tests/inventory_trasnfer_test.tscn.
T01 through T04 and the final separator do not prove cleanup or exit.
Watch until both exits and all streams close. At 60,000 ms an incomplete
attempt is TIMEOUT even if it later closes. Preserve late records and flag
faults independently. The passive reducer never signals processes.
C4.8 allowed a separate graceful close only after verifying ownership,
the complete expected transcript, quiet cleanup time and no unresolved
diagnostics. Record this separately from natural exit.

Malformed input or an observer exception blocks assessment. PENDING,
TIMEOUT, FAULT, INDETERMINATE and REVIEW all confer zero gameplay credit.
REVIEW only indicates two zero exit codes, a window observation and timely
closures without a reported fault. It does not authenticate any event.
Hash all closed streams, compare pre/post files and isolated storage, and
independently review lifecycle and output before producing C4.6 metadata.
Never infer positive isolation, ownership or postflight fields from this
reducer. Preserve partial artifacts and stop on discrepancies.

Rollback means stopping use and preserving all files pending separate
instructions. No automatic removal, reset or worktree operations.
