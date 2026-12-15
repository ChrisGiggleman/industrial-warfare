#requires -Version 7.2
# No child processes, project imports, test execution or evidence writes.
$ErrorActionPreference='Stop'
Set-StrictMode -Version Latest
Import-Module (Join-Path $PSScriptRoot IndustrialWarfareRegression.psm1) -Force
$root = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../..'))
$pilot = @(Get-RegressionPlan)
$all = @(Get-RegressionPlan -Selection All)
$results = [Collections.Generic.List[string]]::new()
function Confirm-Fixture($Name, $Actual, $Expected) {
    if ($Actual -cne $Expected) { throw "$Name expected $Expected, got $Actual" }
    $results.Add("$Name $Expected")
}
Confirm-Fixture 'inventory' $all.Count 120
Confirm-Fixture 'sections' ($all | Measure-Object ExpectedChecks -Sum).Sum 1564
Confirm-Fixture 'pilot order' ($pilot.Id -join ',') 'P03,P04,P05,P06,P02,P01,P07,P08,P09,P10'
Confirm-Fixture 'pilot total' ($pilot | Measure-Object ExpectedChecks -Sum).Sum 112
Confirm-Fixture 'wave 8' (Get-RegressionPlan -Selection All -Configuration production -Wave 8).Count 7
Confirm-Fixture 'legacy' (Get-RegressionPlan -Configuration legacy_entry).Id P10
Confirm-Fixture 'P01 alone' (Get-RegressionPlan -Selection P01).Order 9

# Independently synthesize expected positive output from static test source.
# Read the resource path from the scene. Never execute GDScript.
function Get-SyntheticLines($Row) {
    $scene = Get-Content -LiteralPath (Join-Path $root "tests/$($Row.Scene)") -Raw
    $refs = [regex]::Matches($scene,'path="res://([^"]+\.gd)"')
    if ($refs.Count -ne 1) { throw 'Ambiguous test script' }
    $source = Get-Content -LiteralPath (Join-Path $root $refs[0].Groups[1].Value)
    $values = [Collections.Generic.Queue[int]]::new([int[]]@(10,198,2,8,200,0,8,200,0,0,200,0,0,0))
    foreach ($line in $source) {
        if ($line -cmatch '^\s*print\("([^"]+)"\)$') { $Matches[1] }
        elseif ($Row.Id -eq 'P01' -and $line -cmatch '^\s*print\("([^"]+)",') {
            $Matches[1]+$values.Dequeue()
        } elseif ($line -cmatch '^\s*_pass\("(\w+)", "([^"]+)"\)') {
            $id=$Matches[1]; $message=$Matches[2]
            if ($Row.Id -in 'P09','P10') { "$id. $message PASS" }
            elseif ($Row.Id -eq 'P08') { "SUBTRIAL PASS $id"+': '+$message }
            else { "PASS $id"+': '+$message }
        } elseif ($line -cmatch '^\s*print\("(.+)", passed, "(.+)"\)') {
            $Matches[1]+$Row.ExpectedChecks+$Matches[2]
        } elseif ($line -cmatch '^\s*_pass\("P11" if sealed_mode else "P9", "(.+)"\)') {
            $first=$Matches[1]
        } elseif ($line -cmatch '^\s*_pass\("P12" if sealed_mode else "P10", "(.+)"\)') {
            $second=$Matches[1]
            "SUBTRIAL PASS P9: $first"
            "SUBTRIAL PASS P10: $second"
            "SUBTRIAL PASS P11: $first"
            "SUBTRIAL PASS P12: $second"
        } elseif ($line -cmatch '^\s*\["([A-X])", "([^"]+)", \[') {
            'PASS '+$Matches[1]+': '+$Matches[2]
        }
    }
}

$transcripts=@{}
foreach ($row in $pilot) { $transcripts[$row.Id]=@(Get-SyntheticLines $row) }
function Invoke-OfflineCase {
    param($Name, $Id, $Expected, [scriptblock]$Edit={}, [scriptblock]$AfterHash={}, [scriptblock]$BeforeHash={})
    $row = $pilot | Where-Object Id -eq $Id
    $m=@{ RunId="synthetic-$Id"; Kind='Synthetic'; DurationMs=50; Termination='Natural'
          ExitCode=0; Complete=$true; SHA256=@{} }
    foreach ($field in 'Id','Scene','Configuration','Runtime','ProjectBlob','ManifestBlob') { $m[$field]=$row.$field }
    $lines = @($transcripts[$Id])
    $stderrText=''; $engineText=''; $separator=[string][char]10
    . $Edit
    $streams=@{
        stdout=[Text.Encoding]::UTF8.GetBytes(($lines -join $separator)+$separator)
        stderr=[Text.Encoding]::UTF8.GetBytes($stderrText)
        engine=[Text.Encoding]::UTF8.GetBytes($engineText)
    }
    . $BeforeHash
    foreach ($key in $streams.Keys) {
        $m.SHA256[$key]=[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($streams[$key]))
    }
    . $AfterHash
    try {
        $report=Measure-RegressionEvidence -Metadata $m -Streams $streams
        $status=$report.Status
    } catch {
        if ($Expected -ne 'BLOCKED' -or $_.Exception.Message -notmatch '^(Evidence identity mismatch|Corrupt stream|Invalid lifecycle|Missing byte stream|Missing or unsupported|Capture |Evidence size limit|Evidence line limit)') { throw }
        $status='BLOCKED'
    }
    Confirm-Fixture $Name $status $Expected
    if ($status -eq 'SYNTHETIC_MATCH') {
        Confirm-Fixture "$Name distinct labels" @($report.Observed | Sort-Object -Unique).Count $row.ExpectedChecks
        Confirm-Fixture "$Name no gameplay credit" $report.VerifiedGameplaySections 0
    }
}

foreach ($row in $pilot) { Invoke-OfflineCase "positive-$($row.Id)" $row.Id SYNTHETIC_MATCH }
Invoke-OfflineCase 'empty' P01 INDETERMINATE { $lines=@() }
Invoke-OfflineCase 'missing' P02 INDETERMINATE { $lines=$lines[1..18] }
Invoke-OfflineCase 'duplicate' P03 REVIEW { $lines+=$lines[0] }
Invoke-OfflineCase 'order' P05 REVIEW { $lines[0],$lines[1]=$lines[1],$lines[0] }
Invoke-OfflineCase 'counter' P02 FAIL { $lines[-1]=$lines[-1].Replace('18/18','17/18') }
Invoke-OfflineCase 'assertion before banner' P03 FAIL { $lines=@('Assertion failed: synthetic')+$lines }
Invoke-OfflineCase 'late error' P04 FAIL { $engineText='SCRIPT ERROR: synthetic' }
Invoke-OfflineCase 'progress only' P08 INDETERMINATE { $lines=$lines[0..13] }
Invoke-OfflineCase 'missing support' P08 INDETERMINATE { $lines=$lines -cnotmatch '^SUBTRIAL PASS P9:' }
Invoke-OfflineCase 'missing observation' P09 INDETERMINATE { $lines=$lines -cnotmatch '^G preterminal' }
Invoke-OfflineCase 'missing inventory' P01 INDETERMINATE { $lines=$lines -cnotmatch '^PASS: Full' }
Invoke-OfflineCase 'post marker cleanup' P01 INDETERMINATE { $lines=$lines[0..21] }
Invoke-OfflineCase 'deadline' P01 TIMEOUT { $m.DurationMs=60000 }
Invoke-OfflineCase 'timeout' P03 TIMEOUT { $m.Termination='Timeout' }
Invoke-OfflineCase 'forced' P04 INDETERMINATE { $m.Termination='Forced' }
Invoke-OfflineCase 'unknown exit' P07 INDETERMINATE { $m.ExitCode=$null }
Invoke-OfflineCase 'failed exit' P06 ERROR { $m.ExitCode=2 }
Invoke-OfflineCase 'warning' P01 REVIEW { $stderrText='WARNING: synthetic' }
Invoke-OfflineCase 'stderr assertion' P10 FAIL { $stderrText='Assertion failed' }
Invoke-OfflineCase 'foreign output' P02 REVIEW { $lines+='unrelated line' }
Invoke-OfflineCase 'spoofed label' P03 REVIEW { $lines[0]='PASS A: unrelated' }
Invoke-OfflineCase 'project' P06 BLOCKED { $m.ProjectBlob='wrong' }
Invoke-OfflineCase 'manifest' P04 BLOCKED { $m.ManifestBlob='wrong' }
Invoke-OfflineCase 'runtime' P01 BLOCKED { $m.Runtime='wrong' }
Invoke-OfflineCase 'configuration' P10 BLOCKED { $m.Configuration='production' }
Invoke-OfflineCase 'scene' P01 BLOCKED { $m.Scene='../other.tscn' }
Invoke-OfflineCase 'invalid lifecycle' P01 BLOCKED { $m.Complete='false' }
Invoke-OfflineCase 'missing stream' P01 BLOCKED {} { $streams.Remove('engine') }
Invoke-OfflineCase 'corrupt raw' P02 BLOCKED {} { $streams.stdout[0]=0 }
Invoke-OfflineCase 'truncated' P09 INDETERMINATE { $m.Complete=$false }
Invoke-OfflineCase 'malformed UTF8' P05 INDETERMINATE {} {} { $streams.stdout[0]=255 }
Invoke-OfflineCase 'mirror' P08 SYNTHETIC_MATCH { $engineText=$lines -join [char]10 }
Invoke-OfflineCase 'CRLF' P06 SYNTHETIC_MATCH { $separator=[string][char]13+[char]10 }
# Captured-shaped data below is synthetic. It can never earn gameplay credit.
function Set-ExampleCapture([hashtable]$Meta) {
    $Meta.Kind='Captured'
    $Meta.RunId='capture-0123456789abcdef0123456789abcdef'
    $Meta.Build='4.6.2.stable.official.71f334935'
    $Meta.ConsoleSHA256='2A12DF24D1545FF3924A1F40E8ED9F4EC7CE9B140814C1B566DCD2BDF7B79492'
    $Meta.EngineSHA256='975BF1D254B989EE12B64DF4D07DA692A31175F72424BAA180F1078BFC0D71B0'
    $Meta.RuntimeTree='27de519f2b24c49df39b3e03bb4638d3b93b38fd'
    $Meta.ConsolePid=100; $Meta.EnginePid=101
    $Meta.StartedUnixMs=1797300000000L; $Meta.ClosedUnixMs=1797300000050L
    $Meta.Isolated=$true; $Meta.OwnershipVerified=$true
    $Meta.StreamsClosed=$true; $Meta.PostflightClean=$true
}
Invoke-OfflineCase 'relabelled synthetic' P07 BLOCKED { $m.Kind='Captured' }
Invoke-OfflineCase 'missing provenance' P01 BLOCKED { Set-ExampleCapture $m; $m.Remove('EngineSHA256') }
Invoke-OfflineCase 'wrong engine' P01 BLOCKED { Set-ExampleCapture $m; $m.Build='unknown' }
Invoke-OfflineCase 'shared PID' P01 BLOCKED { Set-ExampleCapture $m; $m.EnginePid=$m.ConsolePid }
Invoke-OfflineCase 'reversed clock' P01 BLOCKED { Set-ExampleCapture $m; $m.ClosedUnixMs=100 }
Invoke-OfflineCase 'duration disagreement' P01 BLOCKED { Set-ExampleCapture $m; $m.DurationMs=5000 }
Invoke-OfflineCase 'open capture' P01 BLOCKED { Set-ExampleCapture $m; $m.StreamsClosed=$false }
Invoke-OfflineCase 'unisolated' P01 BLOCKED { Set-ExampleCapture $m; $m.Isolated=$false }
Invoke-OfflineCase 'uncertain ownership' P01 BLOCKED { Set-ExampleCapture $m; $m.OwnershipVerified='true' }
Invoke-OfflineCase 'dirty postflight' P01 BLOCKED { Set-ExampleCapture $m; $m.PostflightClean=$false }
Invoke-OfflineCase 'no engine record' P01 REVIEW { Set-ExampleCapture $m }
Invoke-OfflineCase 'captured ceiling' P07 CANDIDATE {
    Set-ExampleCapture $m
    $engineText=$lines -join [char]10
}
Invoke-OfflineCase 'oversized stream' P01 BLOCKED {} {} { $streams.stdout=[byte[]]::new(4MB+1) }
Invoke-OfflineCase 'aggregate limit' P01 BLOCKED {} {} {
    $streams.engine=[byte[]]::new(4MB)
    $streams.stderr=[byte[]]::new(4MB)
}
Invoke-OfflineCase 'line bound' P01 BLOCKED { $lines+='x'*16385 }
Invoke-OfflineCase 'line count' P01 BLOCKED { $stderrText=([string][char]10)*20001 }
Invoke-OfflineCase 'truncated UTF8' P01 INDETERMINATE {} {} { $streams.stdout=[byte[]]@(0xe2,0x82) }

function Confirm-Rejection($Name,[scriptblock]$Probe,[string]$Pattern) {
    try { $null = & $Probe }
    catch {
        if ($_.Exception.Message -notmatch $Pattern) { throw }
        $results.Add("$Name rejected")
        return
    }
    throw "$Name unexpectedly accepted"
}

$fixture = Join-Path $PSScriptRoot 'fixtures/P01 synthetic'
$disk = Read-RegressionBundle -Directory $fixture
Confirm-Fixture 'bundle with spaces' $disk.Status SYNTHETIC_MATCH
Confirm-Fixture 'fixture archive absent' ($null -eq $disk.Archive) $true
$module = Get-Module IndustrialWarfareRegression
Confirm-Rejection 'protected archive' {
    & $module { param($dir) Assert-ArchivePolicy $dir $dir } $fixture
} '^Archive root not approved'
Confirm-Rejection 'parent traversal' {
    & $module { Resolve-LocalDirectory '..\unsafe' }
} '^Unsafe directory syntax'
Confirm-Rejection 'network input' {
    & $module { Resolve-LocalDirectory '\\offline.invalid\unused' }
} '^Unsafe directory syntax'
Confirm-Rejection 'metadata limit' {
    & $module { ConvertFrom-BundleMetadata ([byte[]]::new(32KB+1)) }
} '^Metadata size limit'
Confirm-Rejection 'duplicate metadata' {
    & $module { ConvertFrom-BundleMetadata ($Utf8.GetBytes('{"Kind":"Captured","kind":"Synthetic"}')) }
} '^Duplicate metadata key'
Confirm-Rejection 'duplicate stream key' {
    & $module { ConvertFrom-BundleMetadata ($Utf8.GetBytes('{"SHA256":{"stdout":"a","stdout":"b"}}')) }
} '^Duplicate stream digest key'
Confirm-Rejection 'incorrect manifest pin' {
    & $module { Read-PinnedText 'tools/industrial_warfare_u1a_isolated_accepted.csv' ('0'*40) }
} '^Unexpected bytes'
Confirm-Rejection 'empty plan' {
    Get-RegressionPlan -Configuration legacy_entry -Wave 8
} '^No suites match'
$results
"OK: $($results.Count) offline checks. Synthetic inputs only. Godot launches: 0."
