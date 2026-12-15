# Industrial Warfare C4.4–C4.6 offline regression runner

## Scope and commands

Run from the Windows engineering checkout with PowerShell 7.2 or later. Developed on
7.7.0 at 7e5a0331182311cee5fd6b3f9424caffccc5ec9f. This tool has no process
launcher, Godot invocation, project import, network or Git mutation mode.
It lists manifests or evaluates complete evidence supplied by the caller.

```powershell
./tools/run_u1a_regression.ps1
./tools/run_u1a_regression.ps1 -Selection All -Configuration production -Wave 8
./tools/run_u1a_regression.ps1 -Selection All -Format Csv
./tools/run_u1a_regression.ps1 -Selection P01 -Format Json
./tools/regression/Test-OfflineRegression.ps1
./tools/run_u1a_regression.ps1 -EvidenceDirectory './tools/regression/fixtures/P01 synthetic' -Format Json
```

Plan mode defaults to Pilot. Wave zero means no wave filter. Configuration
values are All, u1a, production and legacy_entry. The single P01 selection
is for lifecycle work. All lists 120 suites and 1,564 manifest-expected
sections. Only the ten reviewed pilot scenes support offline evaluation.
Object output is the default. JSON is an array. CSV encodes nested values
as JSON. A successful invocation means a report was produced. Inspect
Status before interpreting it. A blocked input raises a terminating error.

## Immutable inputs

The module verifies the Git blob ID of each CSV directly over its bytes.
Use checked-out LF files. Do not rewrite or sort manifests. The order is
U1A, production, legacy, preserving CSV order within each. Wave numbering
resets. Pilot IDs identify cases independently of run order. The planner
checks the declared runtime and configuration source, unique scene names,
counts and single direct script paths. Script existence is checked locally.
This is not a full integrity check of a future execution workspace.

- Runtime 942b0cd65273fb808be6f2d2ac0fc0c286c44a9a, tree 27de519f2b24c49df39b3e03bb4638d3b93b38fd.
- Manifest checkpoint fb7dca71b552f3929705f38fc534ff5b74f469b7.
- U1A 4/28, project blob 38fe5557a3fe88f7c60bb2343386b3509bf057a3.
- Production 112/1475, project blob 8cddcd7737b7c7a1240ec6104892ec01c561f700.
- Legacy 4/61, project blob 448ebf3578229d3d030289f825157060b0128681.

The approved manifests, runtime and configuration sources remain listed
in AGENTS.md. Historical CSV statuses remain unchanged. The prior manual
F5 result of 6/6 remains separate. No automation replaces F5.

## Pilot contract

tools/regression/u1a_pilot.json contains exact nonempty synthetic lines
in predicted stdout order, labels, scene filenames and provisional ceilings.
The module pins the file by SHA-256. Updating both requires review. P01
labels T01 to T04 are internal names for its four success messages.
The offline fixture includes expected numeric diagnostics and the closing
separator. P02 uses the printed 18/18 counter. P03 includes a separate
M/N observation. P04 to P06 retain the inherited labels. P07 includes
the startup line. P08 requires 24 positive and five negative subtrials,
two progress messages and A through X for 24 actual sections. P09 requires
the G observation and its later section. P10 needs the legacy configuration.

| ID | Manifest position | Sections | Proposed observation ceiling in seconds |
|---|---|---:|---:|
| P03 | U1A 1 | 16 | 600 |
| P04 | U1A 2 | 7 | 600 |
| P05 | U1A 3 | 2 | 300 |
| P06 | U1A 4 | 3 | 600 |
| P02 | Production 1/1 | 18 | 180 |
| P01 | Production 2/9 | 4 | 60 |
| P07 | Production 6/4 | 10 | 300 |
| P08 | Production 8/3 | 24 | 600 |
| P09 | Production 8/6 | 12 | 900 |
| P10 | Legacy 1/4 | 16 | 600 |

Totals are ten suites and 112 expected sections. These ceilings have
no measured runtime basis. The module classifies recorded durations and
termination metadata. It never starts a timer or terminates a process.

## Evidence contract

Use a separate directory per suite and attempt. The supplied example
under tools/regression/fixtures/P01 synthetic is entirely synthetic.
The example's zero-byte stderr.txt and engine.log are intentional.

- metadata.json holds RunId, Kind (Synthetic or Captured), Id, Scene,
  Configuration, Runtime, ManifestBlob, ProjectBlob, DurationMs (integer),
  Termination (Natural, Timeout, Forced or Unknown), ExitCode (integer or
  null), Complete (boolean) and SHA256 (stdout, stderr, engine).
- stdout.txt, stderr.txt and engine.log contain complete original bytes.
  Hash all three before decoding. Do not redact or edit source evidence
  in place. Restrict access and keep sensitive material out of reports.
- The input metadata is a claim from the producer. Matching hashes detect
  changed streams, but do not authenticate the producer or execution.
- The reader takes a complete, closed, bounded local bundle in memory.
  Live stream collection is outside C4.6. Never supply an active capture.
- ArchiveRoot is disabled by an empty approval list. No external evidence
  root has been approved. Enabling archival requires review of an exact
  canonical local root outside repositories, historical evidence and
  handoffs. Require a dedicated ACL and no concurrent path changes.
  Input and destination trees must be disjoint. The reserved writer uses
  unique folders and create-new files, then verifies each copy. Never
  delete partial evidence. No live archive writes were tested in C4.6.
- Without -ArchiveRoot the reader only reads. It returns status, plan,
  lifecycle, diagnostics, hashes, observed, missing and duplicate labels,
  unexpected lines, first mismatch and marker presence. It never deletes
  raw files or automatically retries. Save derived reports separately.

Stdout supplies sections. UTF-8 is decoded strictly. Empty lines and normal
line-ending differences are tolerated. Matching engine output cannot add
sections. Unexpected output, including startup headers and warnings, needs
review until real output is classified. A missing section or incomplete
exit cannot match. Scan through the final byte on all channels. Exact
approved lines containing words like "failed" are recognized as expected.
Wrong counters, failures, timeout, incomplete lifecycle, nonzero exit or
unclassified lines prevent a clean match. TIMEOUT takes precedence over
other outcomes while diagnostics remain available.

SYNTHETIC_MATCH validates a fixture. CANDIDATE is the highest possible
captured outcome. FAIL, ERROR, TIMEOUT, INDETERMINATE and REVIEW all
require investigation. Every report gives zero verified gameplay credit.
The harness constructs independent synthetic stdout from static GDScript
text and uses negative variants. It never executes a Godot test.

## C4.6 hardening and review

The directory reader checks each existing path component for links on a
fixed Windows drive, opens all four files exclusively for one bounded
snapshot and rejects linked files. Use only approved input locations.
Exclusive access cannot prove that a producer has finished or prevent
later changes. Preserve the producer's raw bytes independently.

Limits are 32 KiB of JSON, 4 MiB per stream, 8 MiB total on disk, 20,000
LF delimiters and 16,384 UTF-16 code units between LFs per decoded stream.
Duplicate top-level and SHA256 keys are rejected. Never trim oversized
logs to get a match. Keep them for review. Malformed data or missing
identity can block analysis regardless of recorded timing.

A Captured bundle must include these additional producer claims.

- RunId is capture- followed by 32 lowercase hexadecimal characters.
- RuntimeTree, Build, ConsoleSHA256 and EngineSHA256 must match the pins
  in Assert-CaptureRecord. The accepted build is 4.6.2.stable.official.71f334935.
- ConsolePid and EnginePid are distinct positive integers. StartedUnixMs
  and ClosedUnixMs are ordered positive integers. The wall-clock interval
  must agree with positive monotonic DurationMs within one second.
- Isolated, OwnershipVerified, StreamsClosed and PostflightClean must
  each be boolean true. Preserve failed preconditions as blocked raw
  observations. Never invent a field to satisfy this schema.
- Empty engine output requires review. Ambiguous wrapper relationships
  remain blocked until observed and reviewed. These checks constrain
  reported provenance but do not authenticate a process.

C4.4 added tools/run_u1a_regression.ps1, the module, validation harness,
pilot JSON and four P01 synthetic fixture files in tools/regression, plus
this document. C4.5 reviewed all nine. C4.6 hardened the module, extended
the harness and finalized this plan. All nine belong to one delivery.
The PowerShell 7.7.0 harness on Windows completed 101 offline checks. The
planner resolved 120 distinct scripts. CSV and JSON fixture replay
reported SYNTHETIC_MATCH with zero gameplay credit. No Godot invocation,
live process validation, fresh import or new F5 evidence was involved.

Delivery starts at 7e5a0331182311cee5fd6b3f9424caffccc5ec9f. The first
commit adding this document identifies the delivered version. Use the
following read-only lookup to obtain its exact hash from local history.

```powershell
git --no-optional-locks log -1 --no-ext-diff --no-textconv --format=%H --diff-filter=A -- docs/CODEX_GODOT_REGRESSION_RUNNER.md
```

Push target is origin/codex/engineering-foundation. Push confirmation
occurs after the commit is sealed. The dated external CODEX_HANDOFF.md
records the exact commit, push outcome and independent remote comparison.
Do not infer publication from the local branch alone.

## P01 lifecycle experiment for separate approval

Authorize one rendered observation only. Use production wave 2 order 9,
res://tests/inventory_trasnfer_test.tscn with the actual direct script
res://scripts/components/test_inventory_transfer.gd. Keep the spelling.
This preliminary experiment does not count toward a formal pilot.

1. Prepare a new isolated execution copy at the runtime SHA in an approved
   location. Verify its tree before applying only project.godot from
   4cc18872918f04863f3c951eabb0c46116330fe2. Expect the production blob
   above and res://scenes/core/main_gameplay_c5b_i2c_c.tscn. Verify the
   exact authorized difference, no staged changes and inventory metadata.
   Never run from the engineering or preserved verification checkouts.
2. Prefer a dedicated disposable Windows user profile with separate
   writable user data, temp, import cache and evidence storage. Use an
   already isolated profile or obtain explicit provisioning approval.
   Verify actual user data and log destinations, access boundaries and
   lack of competing editor activity before project execution. A different
   project path alone is insufficient. No project setting or global profile
   edits. Stop if isolation cannot be established. Any first import requires
   separate explicit scope and its own log and timing.
3. Recheck both previously identified 4.6.2 binaries and build
   4.6.2.stable.official.71f334935. Use the console executable with explicit
   --path, --scene and --log-file arguments, preserving rendered defaults.
   The installed help advertises these flags. Parity remains unverified.
   No headless, accelerated time, auto-quit or test edits.
4. A separately approved observer should record PID, creation time,
   executable, descendants and native window ownership. Start a monotonic
   clock and drain stdout and stderr concurrently as raw bytes until EOF.
   Keep separate engine output, startup header, exact argument vector,
   renderer, assertion mode evidence, timestamps and exit details. Freeze
   and hash the files after all writers close. Never infer a child exit
   from the console wrapper alone.
5. At the fourth marker continue observing. The test frees additional
   inventory objects and prints a separator before final cleanup. Observe
   natural exit up to 60 seconds from launch. A live process at the deadline
   is TIMEOUT. Record and stop further launches. Any close or termination
   requires a separately approved policy for the exact owned processes.
   Never stop by name. Retain late errors and all partial evidence.
6. Compare pre/post project, staged state, configuration, metadata and
   isolated storage. Retain all artifacts. Report the four labels, actual
   numeric output, any unsolicited lines, timings, ownership and natural
   exit behavior. No automatic acceptance. A separate negative engine
   control must establish assertion behavior before claiming parity.
   No P02 to P10 execution, concurrent runs, cleanup or automatic retries.

## P01 isolation boundary and approval gates

Proposed layout for an isolated Windows execution identity, pending
approval of the exact account and destinations. Use a standalone runtime
copy without shared Git administration or access to existing worktrees.
If a linked checkout is required, stop for separate placement approval.

- Runtime copy under the isolated profile in Industrial-Warfare-P01/project.
- Fresh per-run TEMP and TMP, profile-local app data and project-local
  .godot cache. Verify the effective paths under that identity. Keep
  all developer profiles, accepted backups and existing checkouts out
  of its writable access. No global environment or engine setting changes.
- Proposed evidence root E:\GameDev\Industrial-Warfare-Regression-Evidence
  with a fresh per-attempt directory. Keep producer output, raw logs,
  SHA-256 inventory and derived reports separate. No archive permission
  is implied. Keep E:\GameDev\Codex-Handoffs exclusively for reports.
- Compare all runtime files to the approved Git tree and the one allowed
  configuration substitution. Inventory metadata and reparse points.
  If class discovery or imports are needed, obtain import approval first.
- Before launch approve identity provisioning, destination permissions,
  observer implementation and the deadline response. Bind the console
  and engine to executable hashes, PID and creation time. Keep a separate
  observer log including process ancestry, window, command line, elapsed
  time, unexpected exits and stream closure. Never assume identity by PID
  alone. At timeout preserve partial bytes, mark TIMEOUT and stop. If the
  owned process remains live, only an explicitly approved targeted close
  is permissible. Never signal unrelated processes.
- P01 is one rendered observation. No automatic repeat, no P02–P10 and
  no full matrix until reviewed. No runner launch mode currently exists.

Rollback preserves original files and all evidence. Stop use of the
tooling and obtain separate authorization for any revert. Do not reset,
clean or remove worktrees.
