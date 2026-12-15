#requires -Version 7.2
# Offline only. No engine invocation, source mutation, or test acceptance.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$Runtime = '942b0cd65273fb808be6f2d2ac0fc0c286c44a9a'
$Root = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../..'))
$ContractHash = 'CA9EFE38EE9A96C46597E31D02AD404DF564E0E1C53EF954864B92A2DABEA6C6'
$Utf8 = [Text.UTF8Encoding]::new($false,$true)
$Profiles = @(
    @{ Name='u1a'; File='isolated_accepted'; Count=4; Total=28
       Source=$Runtime; Project='38fe5557a3fe88f7c60bb2343386b3509bf057a3'
       Blob='051b5a2272701ae2aa280bef8deac82971c3d17f' }
    @{ Name='production'; File='historical_production_approved'; Count=112; Total=1475
       Source='4cc18872918f04863f3c951eabb0c46116330fe2'; Project='8cddcd7737b7c7a1240ec6104892ec01c561f700'
       Blob='e6d902fb0ee592cd04ff20ea2c56ff2e05cf1cdc' }
    @{ Name='legacy_entry'; File='historical_legacy_approved'; Count=4; Total=61
       Source='995bdcaf4116bee654819d50f691da6075de4289'; Project='448ebf3578229d3d030289f825157060b0128681'
       Blob='b0be550a111248dcaf1543c577bd0aae63d64d0c' }
)

function Get-ByteDigest([byte[]]$Bytes) {
    [Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($Bytes))
}

function Read-LocalBytes([string]$Path) {
    $item = Get-Item -LiteralPath $Path -Force
    if ($item.PSIsContainer -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
        throw "Expected a regular file: $Path"
    }
    return ,([IO.File]::ReadAllBytes($item.FullName))
}

function Read-PinnedText([string]$Relative, [string]$Blob) {
    $bytes = Read-LocalBytes (Join-Path $Root $Relative)
    # Compute the Git blob ID on the exact bytes used for parsing. No filters or index writes.
    $hash = [Security.Cryptography.IncrementalHash]::CreateHash('SHA1')
    try {
        $hash.AppendData($Utf8.GetBytes("blob $($bytes.Length)" + [char]0))
        $hash.AppendData($bytes)
        if ([Convert]::ToHexString($hash.GetHashAndReset()) -ine $Blob) {
            throw "Unexpected bytes for $Relative"
        }
    } finally { $hash.Dispose() }
    $Utf8.GetString($bytes)
}

function Get-PilotContracts {
    $bytes = Read-LocalBytes (Join-Path $PSScriptRoot 'u1a_pilot.json')
    if ((Get-ByteDigest $bytes) -cne $ContractHash) { throw 'Pilot contract checksum mismatch' }
    $Utf8.GetString($bytes) | ConvertFrom-Json
}

function Get-RegressionPlan {
    [CmdletBinding()]
    param(
        [ValidateSet('All','Pilot','P01')][string]$Selection='Pilot',
        [ValidateSet('All','u1a','production','legacy_entry')][string]$Configuration='All',
        [ValidateRange(0,8)][int]$Wave=0
    )
    $contracts = @{}
    foreach ($rule in Get-PilotContracts) { $contracts.Add($rule.scene,$rule) }
    $seen = @{}
    $inventory = foreach ($profile in $Profiles) {
        $manifest = "tools/industrial_warfare_u1a_$($profile.File).csv"
        $rows = @((Read-PinnedText $manifest $profile.Blob) | ConvertFrom-Csv)
        if ($rows.Count -ne $profile.Count -or ($rows | Measure-Object ExpectedChecks -Sum).Sum -ne $profile.Total) {
            throw "Invalid counts in $manifest"
        }
        foreach ($row in $rows) {
            $isolated = $profile.Name -eq 'u1a'
            if ($row.CodeCheckpoint -cne $Runtime -or $row.Configuration -cne $profile.Name -or
                (!$isolated -and $row.ConfigSource -cne $profile.Source)) { throw "Invalid configuration in $manifest" }
            $seen.Add($row.Scene,$true)
            $rule = $contracts[$row.Scene]
            if ($rule -and $rule.labels.Split(' ').Count -ne [int]$row.ExpectedChecks) { throw "Invalid labels for $($row.Scene)" }
            [pscustomobject]@{
                Id = if ($rule) { $rule.id } else { $null }
                Configuration = $profile.Name
                Wave = if ($isolated) { 0 } else { [int]$row.Wave }
                Order = [int]$row.Order
                Scene = $row.Scene
                ExpectedChecks = [int]$row.ExpectedChecks
                ManifestBlob = $profile.Blob
                Runtime = $Runtime
                ConfigSource = $profile.Source
                ProjectBlob = $profile.Project
                TimeoutSeconds = if ($rule) { $rule.timeoutSeconds } else { $null }
                OfflineSupported = [bool]$rule
            }
        }
    }
    if ($seen.Count -ne 120 -or @($inventory | Where-Object OfflineSupported).Count -ne 10) {
        throw 'Incomplete approved inventory'
    }
    $result = @($inventory | Where-Object {
        ($Selection -eq 'All' -or ($Selection -eq 'Pilot' -and $_.OfflineSupported) -or
            ($Selection -eq 'P01' -and $_.Id -eq 'P01')) -and
        ($Configuration -eq 'All' -or $_.Configuration -eq $Configuration) -and
        ($Wave -eq 0 -or $_.Wave -eq $Wave)
    })
    if (!$result.Count) { throw 'No suites match the selection' }
    foreach ($suite in $result) {
        $scenePath = Join-Path $Root "tests/$($suite.Scene)"
        $scene = $Utf8.GetString((Read-LocalBytes $scenePath))
        $refs = [regex]::Matches($scene,'path="res://([^"]+\.gd)"')
        if ($refs.Count -ne 1) { throw "Missing or ambiguous script in $($suite.Scene)" }
        $scriptPath = $refs[0].Groups[1].Value
        if ($scriptPath -cnotmatch '^(tests|scripts/components)/[A-Za-z0-9_]+\.gd$') { throw 'Unexpected script location' }
        $scriptFile = Get-Item -LiteralPath (Join-Path $Root $scriptPath) -Force
        if ($scriptFile.PSIsContainer -or ($scriptFile.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
            throw "Invalid script file for $($suite.Scene)"
        }
        $suite | Add-Member -NotePropertyName Script -NotePropertyValue $scriptPath
    }
    $result
}

function Get-SectionLabel([string]$Line, [string]$Id) {
    if ($Id -eq 'P01') {
        switch -CaseSensitive ($Line) {
            'PASS: Partial transfer and resource conservation' { 'T01' }
            'PASS: Full destination correctly blocked transfer' { 'T02' }
            'PASS: Empty source correctly blocked transfer' { 'T03' }
            'PASS: Invalid transfers correctly rejected' { 'T04' }
        }
    } elseif ($Id -in 'P09','P10') {
        if ($Line -cmatch '^([A-P])\. .+ PASS$') { $Matches[1] }
    } elseif ($Line -cmatch '^PASS ([A-X][0-9]*): .+$') { $Matches[1] }
}

# Evidence policy is independent of caller-provided metadata. No external
# archive location has been approved. Only a reviewed exact root can enable it.
$ApprovedArchives = @()
$BundleNames = 'metadata.json','stdout.txt','stderr.txt','engine.log'
$StreamLimit = 4MB
$BundleLimit = 8MB
$MetadataLimit = 32KB

function Resolve-LocalDirectory([string]$Path) {
    # Resolve PowerShell's current filesystem location without following links.
    if (!$IsWindows -or $Path -match '^[\\/]{2}|::|^(?![A-Za-z]:[\\/])[^\\/]*:' -or
        $Path -match '(^|[\\/])\.\.([\\/]|$)') { throw 'Unsafe directory syntax' }
    $full = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Path)
    if ($full -notmatch '^[A-Za-z]:\\' -or $full.Substring(2).Contains(':')) { throw 'Local drive required' }
    $full = [IO.Path]::TrimEndingDirectorySeparator([IO.Path]::GetFullPath($full))
    $part = [IO.Path]::GetPathRoot($full)
    if ([IO.DriveInfo]::new($part).DriveType -ne [IO.DriveType]::Fixed) { throw 'Fixed drive required' }
    foreach ($segment in $full.Substring($part.Length).Split('\')) {
        if (!$segment -or $segment -match '[. ]$') { throw 'Ambiguous path component' }
        $part = [IO.Path]::Combine($part,$segment)
        $entry = Get-Item -Force -LiteralPath $part
        if (!$entry.PSIsContainer -or ($entry.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
            throw 'Directory missing or linked'
        }
    }
    $full
}

function Assert-ArchivePolicy([string]$Destination, [string]$InputDirectory) {
    if ($Destination -notin $ApprovedArchives) { throw 'Archive root not approved' }
    $base = Resolve-LocalDirectory $Destination
    $source = Resolve-LocalDirectory $InputDirectory
    $protected = @($source, $Root, 'E:\GameDev\Codex-Handoffs', 'C:\Users\lwsoc\.codex\worktrees')
    foreach ($other in $protected) {
        if (($base+'\').StartsWith($other+'\',[StringComparison]::OrdinalIgnoreCase) -or
            ($other+'\').StartsWith($base+'\',[StringComparison]::OrdinalIgnoreCase)) {
            throw 'Archive root overlaps a protected directory'
        }
    }
    $parent = [IO.DirectoryInfo]::new($base)
    while ($null -ne $parent) {
        if (Test-Path -LiteralPath (Join-Path $parent.FullName '.git')) { throw 'Archive inside repository' }
        $parent = $parent.Parent
    }
    $base
}

function Read-ClosedBundle([string]$Directory) {
    $base = Resolve-LocalDirectory $Directory
    $handles = @{}
    $files = @{}
    $total = 0L
    try {
        # Hold every member exclusively until the complete snapshot is in memory.
        foreach ($name in $BundleNames) {
            $file = Get-Item -Force -LiteralPath (Join-Path $base $name)
            if ($file.PSIsContainer -or ($file.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
                throw "Invalid evidence file: $name"
            }
            $handle = [IO.File]::Open($file.FullName,'Open','Read','None')
            $handles[$name] = $handle
            $limit = if ($name -eq 'metadata.json') { $MetadataLimit } else { $StreamLimit }
            $total += $handle.Length
            if ($handle.Length -gt $limit -or $total -gt $BundleLimit) { throw "Evidence size limit: $name" }
        }
        foreach ($name in $BundleNames) {
            $h = $handles[$name]
            $buffer = [byte[]]::new($h.Length)
            $offset = 0
            while ($offset -lt $buffer.Length) {
                $n = $h.Read($buffer,$offset,$buffer.Length-$offset)
                if (!$n) { throw "Short read: $name" }
                $offset += $n
            }
            if ($h.Length -ne $buffer.Length) { throw "Changed length: $name" }
            $files[$name] = $buffer
        }
    } finally {
        foreach ($h in $handles.Values) { $h.Dispose() }
    }
    $files
}

function Assert-StreamBounds([hashtable]$Streams) {
    $sum = 0L
    foreach ($key in 'stdout','stderr','engine') {
        $bytes = $Streams[$key]
        if ($bytes -isnot [byte[]]) { throw "Missing byte stream: $key" }
        $sum += $bytes.Length
        if ($bytes.Length -gt $StreamLimit -or $sum -gt $BundleLimit) { throw 'Evidence size limit' }
    }
}

function Assert-CaptureRecord([hashtable]$Record) {
    # Self-reported provenance is necessary but cannot prove a genuine run.
    $pins = @{
        RuntimeTree='27de519f2b24c49df39b3e03bb4638d3b93b38fd'
        Build='4.6.2.stable.official.71f334935'
        ConsoleSHA256='2A12DF24D1545FF3924A1F40E8ED9F4EC7CE9B140814C1B566DCD2BDF7B79492'
        EngineSHA256='975BF1D254B989EE12B64DF4D07DA692A31175F72424BAA180F1078BFC0D71B0'
    }
    foreach ($key in $pins.Keys) {
        if ($Record[$key] -isnot [string] -or $Record[$key] -cne $pins[$key]) { throw "Capture identity mismatch: $key" }
    }
    if ($Record.RunId -cnotmatch '^capture-[a-f0-9]{32}$') { throw 'Capture run ID invalid' }
    foreach ($key in 'ConsolePid','EnginePid','StartedUnixMs','ClosedUnixMs') {
        if (($Record[$key] -isnot [long] -and $Record[$key] -isnot [int]) -or $Record[$key] -le 0) {
            throw "Capture field invalid: $key"
        }
    }
    if ($Record.ConsolePid -eq $Record.EnginePid -or $Record.ClosedUnixMs -lt $Record.StartedUnixMs -or
        $Record.DurationMs -le 0 -or [Math]::Abs($Record.ClosedUnixMs-$Record.StartedUnixMs-$Record.DurationMs) -gt 1000) {
        throw 'Capture process or clock mismatch'
    }
    foreach ($key in 'Isolated','OwnershipVerified','StreamsClosed','PostflightClean') {
        if ($Record[$key] -isnot [bool] -or !$Record[$key]) { throw "Capture incomplete: $key" }
    }
}

function ConvertFrom-BundleMetadata([byte[]]$Bytes) {
    if (!$Bytes.Length -or $Bytes.Length -gt $MetadataLimit) { throw 'Metadata size limit' }
    $json = $Utf8.GetString($Bytes)
    $doc = [System.Text.Json.JsonDocument]::Parse([string]$json)
    try {
        $keys = @{}
        foreach ($property in $doc.RootElement.EnumerateObject()) {
            if ($keys.ContainsKey($property.Name)) { throw 'Duplicate metadata key' }
            $keys[$property.Name] = $true
            if ($property.Name -eq 'SHA256') {
                $streams = @{}
                foreach ($stream in $property.Value.EnumerateObject()) {
                    if ($streams.ContainsKey($stream.Name)) { throw 'Duplicate stream digest key' }
                    $streams[$stream.Name] = $true
                }
            }
        }
    } finally { $doc.Dispose() }
    $json | ConvertFrom-Json -AsHashtable -Depth 4
}

function Measure-RegressionEvidence {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][hashtable]$Metadata,
        [Parameter(Mandatory)][hashtable]$Streams
    )
    $m = $Metadata
    if (!$m.ContainsKey('ExitCode')) { throw 'Missing exit code field' }
    $row = Get-RegressionPlan -Selection Pilot | Where-Object { $_.Id -ceq $m.Id }
    if (!$row) { throw 'Missing or unsupported pilot ID' }
    $rule = Get-PilotContracts | Where-Object { $_.id -ceq $m.Id }
    foreach ($field in 'Id','Runtime','Configuration','ManifestBlob','ProjectBlob','Scene') {
        if ($m[$field] -isnot [string] -or $m[$field] -cne $row.$field) { throw "Evidence identity mismatch: $field" }
    }
    if ($m.Kind -isnot [string] -or $m.Kind -cnotin 'Synthetic','Captured' -or
        $m.RunId -isnot [string] -or $m.RunId -cnotmatch '^[A-Za-z0-9_-]{1,80}$' -or
        $m.Termination -isnot [string] -or $m.Termination -cnotin 'Natural','Timeout','Forced','Unknown' -or
        ($m.DurationMs -isnot [long] -and $m.DurationMs -isnot [int]) -or $m.DurationMs -lt 0 -or
        $m.Complete -isnot [bool] -or $m.SHA256 -isnot [hashtable]) { throw 'Invalid lifecycle metadata' }

    if ($m.Kind -ceq 'Captured') { Assert-CaptureRecord $m }
    Assert-StreamBounds $Streams
    $raw = @{}
    $diagnostics = [Collections.Generic.List[string]]::new()
    $failure = $false
    $invalid = $false
    foreach ($key in 'stdout','stderr','engine') {
        if ($Streams[$key] -isnot [byte[]]) { throw "Missing byte stream: $key" }
        $digest = Get-ByteDigest $Streams[$key]
        if ($m.SHA256[$key] -isnot [string] -or $digest -ine $m.SHA256[$key]) { throw "Corrupt stream: $key" }
        try { $value = $Utf8.GetString($Streams[$key]) }
        catch [Text.DecoderFallbackException] { $invalid=$true; $value=''; $diagnostics.Add("$key invalid UTF-8") }
        if ($value.Contains([char]0) -or $value -match '\r(?!\n)') { $invalid=$true; $diagnostics.Add("$key malformed") }
        if ([regex]::Matches($value,"\n").Count -gt 20000 -or $value -match '[^\n]{16385}') {
            throw "Evidence line limit: $key"
        }
        $raw[$key] = @($value.TrimStart([char]0xfeff) -split '\r?\n' | Where-Object { $_.Length -gt 0 })
        foreach ($line in $raw[$key]) {
            if ($line -cnotin $rule.lines -and $line -match '(?i)\b(script error|error|fatal|assertion failed|fail(ed|ure)?|panic|crash(ed)?)\b') {
                $failure = $true
                $diagnostics.Add("$key $line")
            }
        }
    }

    # stdout alone supplies section evidence. A second copy cannot fill a gap.
    $out = $raw.stdout
    $wanted = $rule.lines
    $labels = @(foreach ($line in $out) { Get-SectionLabel $line $row.Id })
    $expected = $rule.labels.Split(' ')
    $missing = @($expected | Where-Object { $_ -cnotin $labels })
    $duplicate = @($labels | Group-Object | Where-Object Count -gt 1 | ForEach-Object Name)
    $unexpected = @($out | Where-Object { $_ -cnotin $wanted })
    $i=0
    $mismatch = $out.Count -ne $wanted.Count
    for ($i=0; $i -lt [Math]::Min($out.Count,$wanted.Count); $i++) {
        if (![string]::Equals($out[$i],$wanted[$i],[StringComparison]::Ordinal)) { $mismatch=$true; break }
    }
    if ($m.Kind -ceq 'Captured' -and !$raw.engine.Count) { $diagnostics.Add('Missing engine log content') }
    if ($raw.stderr.Count) { $diagnostics.Add('Nonempty stderr') }
    if ($raw.engine.Count -and (($raw.engine -join [char]10) -cne ($out -join [char]10))) {
        $diagnostics.Add('Engine output differs from stdout')
    }
    if ($row.Id -eq 'P02' -and @($out | Where-Object {
        $_ -cmatch '^I2B2-A ESCROW AND ALLOCATION SMOKE: [0-9]+/[0-9]+ labeled sections passed$' -and $_ -cne $wanted[-1]
    }).Count) { $failure=$true; $diagnostics.Add('Incorrect P02 counter') }

    # A complete synthetic transcript can only validate the parser.
    $status = if ($m.Termination -ceq 'Timeout' -or $m.DurationMs -ge 1000*$row.TimeoutSeconds) { 'TIMEOUT' }
    elseif ($failure) { 'FAIL' }
    elseif ($m.Termination -cne 'Natural' -or !$m.Complete -or $invalid -or
            ($m.ExitCode -isnot [int] -and $m.ExitCode -isnot [long])) { 'INDETERMINATE' }
    elseif ($m.ExitCode -ne 0) { 'ERROR' }
    elseif ($missing.Count -or $wanted[-1] -cnotin $out -or $out.Count -lt $wanted.Count) { 'INDETERMINATE' }
    elseif ($mismatch -or $diagnostics.Count -or ($labels -join ' ') -cne $rule.labels) { 'REVIEW' }
    elseif ($m.Kind -ceq 'Synthetic') { 'SYNTHETIC_MATCH' }
    else { 'CANDIDATE' }

    [pscustomobject]@{
        RunId=$m.RunId; Kind=$m.Kind; Id=$row.Id; Scene=$row.Scene; Status=$status
        Expected=$expected; Observed=$labels; Missing=$missing; Duplicates=$duplicate
        Unexpected=$unexpected; Diagnostics=$diagnostics.ToArray()
        MarkerPresent=($wanted[-1] -cin $out); TranscriptMatches=(!$mismatch)
        FirstMismatchLine=if ($mismatch) { $i+1 } else { $null }
        DurationMs=$m.DurationMs; Termination=$m.Termination; ExitCode=$m.ExitCode
        Complete=$m.Complete; ContractSHA256=$ContractHash; SHA256=$m.SHA256; Plan=$row; VerifiedGameplaySections=0
    }
}

function Save-RawBundle {
    param([hashtable]$Files, [string]$ArchiveRoot, [string]$InputDirectory)
    $base = Assert-ArchivePolicy $ArchiveRoot $InputDirectory
    $destination = Join-Path $base ([guid]::NewGuid().ToString('N'))
    [void](New-Item -ItemType Directory -Path $destination)
    $destination = Resolve-LocalDirectory $destination
    foreach ($key in $BundleNames) {
        $target = Join-Path $destination $key
        $handle = [IO.File]::Open($target,'CreateNew','Write','None')
        try { $handle.Write($files[$key],0,$files[$key].Length) } finally { $handle.Dispose() }
        if ((Get-FileHash -LiteralPath $target).Hash -ne (Get-ByteDigest $files[$key])) { throw "Archive mismatch at $target" }
    }
    $destination
}

function Read-RegressionBundle {
    [CmdletBinding()]
    param([Parameter(Mandatory)][string]$Directory, [string]$ArchiveRoot)
    if ($ArchiveRoot) { [void](Assert-ArchivePolicy $ArchiveRoot $Directory) }
    $files = Read-ClosedBundle $Directory
    $destination = $null
    if ($ArchiveRoot) { $destination = Save-RawBundle $files $ArchiveRoot $Directory }
    $meta = ConvertFrom-BundleMetadata $files['metadata.json']
    $report = Measure-RegressionEvidence -Metadata $meta -Streams @{
        stdout=$files['stdout.txt']; stderr=$files['stderr.txt']; engine=$files['engine.log']
    }
    $report | Add-Member -NotePropertyName Archive -NotePropertyValue $destination
    $report
}

Export-ModuleMember -Function Get-RegressionPlan,Measure-RegressionEvidence,Read-RegressionBundle
