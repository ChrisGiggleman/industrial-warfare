# Industrial Warfare regression runner

## C4.8 supervised pilot accepted

The developer accepted 10/10 rendered suites and 112/112 expected sections.
Five windows closed through the collector. Five required separately
verified, supervised close requests. No forced termination or timeout
occurred. **Fully unattended end-to-end operation remains unproven.**

The pilot used fresh disposable copies under a non-administrator Windows
identity. The [native isolation amendment](CODEX_P01_ISOLATION.md) applies
only to this trusted workload. The collector pins the approved Windows
executable, staging and evidence paths. Keep raw logs and machine-local
records outside Git. See [pilot evidence and limitations](#accepted-c48-results)
for the assertion controls and reconciliation of separate close records.

The prior 116 historical suites (1,536 expected sections) and four isolated
U1A suites (28) still comprise 120 distinct suites (1,564). The pilot is
a subset. Genuine manual F5 verification remains separate at 6/6.
No further engineering milestone or full rerun is required before the
developer can authorize U1B. This acceptance grants no gameplay changes.

## C4.4–C4.6 offline entry point

The commands below still use the offline planner and bundle reader.
C4.8 used a separate collector and supervised session orchestration.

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

| ID | Manifest position | Sections | Pilot observation ceiling in seconds |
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

The pilot used these previously proposed ceilings. The offline reader
only evaluates recorded timing. The native collector monitors live time.

## Offline evidence contract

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
- The offline ArchiveRoot allowlist remains empty. The separate C4.8
  live evidence destination does not enable offline archival. Enabling
  archival requires review of an exact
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

C4.6 was published as 5922e8e71922a777cd172604cbae30c721d993d1.
The original P01 proposal in that version required separate approval
before any launch. C4.8 superseded its dedicated-profile proposal and
natural-exit-only approach for this pilot. The offline classification
rules remain unchanged.

## C4.8 initial probe (historical stop)

The developer authorized a bounded non-admin native run with per-child
APPDATA, LOCALAPPDATA, TEMP and TMP, unique projects and logs, and pre/post
integrity checks. This supersedes the separate account requirement for
this workload only. The process retains the user's access rights. Never
launch in a repository or the accepted standalone source directories.

NativeGodotCollector.psm1 is an experimental separate collector, not a
validated launcher. Do not use it unattended. The offline parser remains
unchanged. Controlled window closure requires verified console and engine
identities, visible owned window, complete expected transcripts, no
unresolved diagnostics and a monitored cleanup interval. Preserve both
exit codes and all raw streams. Never report controlled closure as natural.

The first attempt used only a disposable
SceneTree path probe. The two executable hashes matched. The 101 offline
checks and 50 synthetic transcript checks passed. The probe reported
Godot 4.6.2.stable.official.71f334935, D3D12 12_0, Forward+, NVIDIA GeForce
RTX 2080 Ti and debug enabled. All seven reported path values matched.
The output streams stdout and engine.log matched after CRLF normalization.
stderr was empty. Debug status does not establish assertion behavior.

The console wrapper was identified, but the observer recorded Unconfirmed
child at 137 ms. It did not retain the candidate image, session, birth
time or precise rejection reason. The wrapper exited with code 0 and
stdout/stderr drained. The engine exit and window ownership are unknown.
No closure or termination request was issued. The stop gate prevented
repository imports, P01, both assertion controls and all ten pilot runs.
No gameplay credit. No runtime defect established.

Postflight compared all eight worktrees and both standalone sources,
including the 1,455 protected metadata files. The only change at that
point was the new collector. This section was added after the comparison.
The failed probe was retained. The resumed run added candidate-level
diagnostics and independent identity checks before window control.

## Accepted C4.8 results

Engineering HEAD 5922e8e71922a777cd172604cbae30c721d993d1. No runtime
or suite edits. These are local rendered CLI results. They confer no
additional F5, F6 or full-matrix acceptance.

### Diagnosis and controls

The first diagnostic run rejected System32/conhost.exe as the engine.
Image and module path failed while identity, session, parent, creation
time and wrapper state matched. This reproduced a first-child selection
defect. The original journal was too sparse to prove its individual
candidate. In the corrected probe the console host appeared at 83 ms
and the verified engine at 132 ms. Both were children of the same wrapper.
The engine owned the rendered window and exited naturally. Only an exact
system console host is recognized separately. Unknown candidates, ambiguous
roles, lifecycle errors and ownership mismatches block control.

Godot 4.6.2.stable.official.71f334935 used D3D12 12_0, Forward+ and the
NVIDIA GeForce RTX 2080 Ti. All profiles selected Jolt. The debug probe
confirmed seven redirected path values. Positive and negative disposable
assertion controls exited naturally. The positive sentinel ran. The negative
assertion generated IW48_INTENTIONAL_NEGATIVE and skipped its sentinel
even though the exit code was zero. Any unresolved diagnostic blocks credit.

### Results

The preliminary production P01 matched all four sections and closed after
3,105 ms of stable complete output, 4,753 ms total. It has zero pilot credit.
All eleven imports exited naturally. Each project retained 1,077 pinned
files with the applicable configuration. Only disposable caches and
generated metadata were allowed. Pilot order and observed durations follow.

| ID | Configuration | Sections matched | Elapsed ms | Graceful close record |
|---|---|---:|---:|---|
| P03 | U1A | 16 | 290629 | separate |
| P04 | U1A | 7 | 209329 | separate |
| P05 | U1A | 2 | 16951 | collector |
| P06 | U1A | 3 | 145991 | separate |
| P02 | Production | 18 | 47116 | separate |
| P01 | Production | 4 | 4677 | collector |
| P07 | Production | 10 | 7115 | collector |
| P08 | Production | 24 | 48452 | collector |
| P09 | Production | 12 | 328432 | separate |
| P10 | Legacy | 16 | 435245 | collector |

All 10 suites and 112 expected sections matched. No pilot timeout, force,
fallback, test failure or natural test exit. Both process exit codes were
zero per suite. P08 included 29 subtrials. P09 retained the preterminal
observation. Neither contributes additional section credit.

### Evidence interpretation

Session orchestration selected suites from Get-RegressionPlan and checked
exact runtime and profile blobs, disposable paths and protected snapshots.
NativeGodotCollector.psm1 is a collection component. The offline entry
point does not orchestrate this entire run. The C4.7 passive reducer and
the C4.6 Natural-only offline classification are separate from this review.

Five live transcripts contained interleaved gameplay observations outside
the synthetic predictions. Each was reviewed against source and checked
against the full ordered test contract. A separate guard verified retained
process identities, ancestry, image paths, session, visible window ownership,
the exact reviewed transcript hash, channel agreement, empty stderr and
over four seconds of stable output before requesting a normal close.
The original observer, unaware of the request, recorded Natural and the
initial strict parser rejected stdout. Preserve those records. For the
five separate rows, controlled-close.jsonl documents the actual request
and takes precedence over the raw termination field. verified-attempts.csv
reconciles these as ControlledRecordedSeparately. No test was rerun to
replace a failed parse. The other five pilot windows were closed directly
by the collector after at least three seconds of quiet output.

The corrected parser recognizes reviewed gameplay records without
granting them section credit. Unknown output is blocking. Final replay
checked raw SHA-256, exits, scene and profile pins, per-channel matches
and ordered output for every suite. Offline checks passed 101/101, plus
50 synthetic collector checks, 46 P03 negative cases and 398 altered
pilot transcripts rejected. These counts overlap in purpose and do not
measure gameplay coverage.

Pre/post comparison included eight worktrees, both standalone sources,
indexes, local branch and cached tracking refs and all 1,455 protected
metadata instances. Only the authorized collector changed during execution.
Engineering reporting edits followed. See evidence-sha256-final.csv for
the verified inventory. The earlier empty evidence-sha256.csv is an
aborted inventory attempt. Preserve the evidence outside Git.

The final parser was verified by replaying the preserved transcripts.
The developer accepted these results as supervised verification. The
publication does not include a fully automated pilot controller.
